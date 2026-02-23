output "vm_name" {
  value = proxmox_vm_qemu.vm_iac.name
}

output "vm_id" {
  value = proxmox_vm_qemu.vm_iac.vmid
}
