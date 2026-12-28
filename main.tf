resource "null_resource" "nginx_setup" {
  triggers = {
    vm_id       = data.azurerm_virtual_machine.main.id
    html_sha256 = filesha256("${path.module}/files/index.html")
  }

  connection {
    type        = "ssh"
    host        = data.azurerm_public_ip.main.ip_address
    user        = var.admin_username
    private_key = file(pathexpand(var.ssh_private_key_path))
    timeout     = "5m"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo DEBIAN_FRONTEND=noninteractive apt-get update",
      "sudo DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=a apt-get install -y nginx"
    ]
  }

  provisioner "file" {
    source      = "${path.module}/files/index.html"
    destination = "/tmp/index.html"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo mv /tmp/index.html /var/www/html/index.html",
      "sudo systemctl enable nginx",
      "sudo systemctl restart nginx"
    ]
  }
}

output "vm_public_ip" {
  value = data.azurerm_public_ip.main.ip_address
}

output "nginx_url" {
  value = "http://${data.azurerm_public_ip.main.ip_address}"
}
