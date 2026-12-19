resource "azurerm_virtual_machine" "main" {
  name                  = "${var.prefix}-vm"
  location              = data.azurerm_resource_group.example.location
  resource_group_name   = data.azurerm_resource_group.example.name
  network_interface_ids = [azurerm_network_interface.main.id]
  vm_size               = var.vm_size

  # Uncomment this line to delete the OS disk automatically when deleting the VM
  delete_os_disk_on_termination = true

  # Uncomment this line to delete the data disks automatically when deleting the VM
  delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = var.admin_username
    admin_password = "Password1234!"
  }
  os_profile_linux_config {
    disable_password_authentication = true
    ssh_keys {
      path     = "/home/${var.admin_username}/.ssh/authorized_keys"
      key_data = file(pathexpand(var.ssh_public_key_path))
    }
  }
  connection {
    type        = "ssh"
    user        = var.admin_username
    private_key = file(pathexpand(var.ssh_private_key_path))
    host        = azurerm_public_ip.main.ip_address
    timeout     = "10m"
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
    source      = "${path.module}/file.txt"
    destination = "/tmp/index.html"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo cp /tmp/index.html /var/www/html/index.html",
      "sudo nginx -t",
      "sudo systemctl restart nginx"
    ]
  }

  depends_on = [
    azurerm_network_interface_security_group_association.main
  ]

  tags = {
    environment = "staging"
  }
}

output "public_ip" {
  value = azurerm_public_ip.main.ip_address
}

output "website_url" {
  value = "http://${azurerm_public_ip.main.ip_address}"
}