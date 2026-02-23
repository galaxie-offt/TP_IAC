resource "proxmox_vm_qemu" "vm_iac" {
  name        = var.vm_name
  target_node = var.target_node
  clone       = var.template_name

  agent  = 1  # qemu-guest-agent
  # cores supprimé (déprécié)
  cpu {
    cores = var.cores  # 2
    type  = "host"     # Optimal VE9
  }
  memory = var.memory  # 2048
  scsihw = "virtio-scsi-pci"
  boot   = "order=scsi0;net0"

  # Disque : type="disk" obligatoire, slot=0 pour scsi0
  disk {
    type    = "disk"          # disk/cdrom/cloudinit/ignore
    storage = "local-lvm"     # Adapte (UI > Storage)
    size    = var.disk_size   # 20G
    slot    = "scsi0"         # Boot disk
    cache   = "writeback"
    iothread = true
  }

  # Réseau net0
  network {
    id     = 0
    model  = "virtio"
    bridge = "vmbr0"
  }

  # DHCP via template (pas ipconfig0 si cloud-init absent)
  ipconfig0 = "ip=dhcp"

# Serial console (fix loop)
  serial {
    id   = 0  # serial0 = 0 (nombre !)
  }

  # VGA → serial (xterm.js)
  vga {
    type = "serial0"
  }

  # OS Ubuntu pour args boot
  qemu_os = "l26"  # Linux 2.6+ (Ubuntu)

  lifecycle {
    ignore_changes = [network]
  }
}
