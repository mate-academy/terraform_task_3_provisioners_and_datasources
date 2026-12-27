resource "terraform_data" "nginx_setup" {
  triggers_replace = [
    data.azurerm_virtual_machine.example.id,
    filesha256("${path.module}/index.html")
  ]

  connection {
    type        = "ssh"
    user        = var.admin_username
    private_key = file(pathexpand(var.private_key_path))
    host        = data.azurerm_public_ip.example.ip_address
    timeout     = "5m"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo apt-get update",
      "sudo apt-get install -y nginx",
      "sudo systemctl enable nginx",
      "sudo systemctl start nginx"
    ]
  }

  provisioner "file" {
    source      = "${path.module}/index.html"
    destination = "/tmp/index.html"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo mv /tmp/index.html /var/www/html/index.html",
      "sudo chown www-data:www-data /var/www/html/index.html",
      "sudo systemctl restart nginx"
    ]
  }
}