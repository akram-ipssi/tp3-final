output "bastion_public_ip" {
  value = aws_eip.bastion.public_ip
}

output "bastion_public_dns" {
  value = aws_instance.bastion.public_dns
}

output "web_private_ips" {
  value = {
    for k, v in aws_instance.web :
    k => v.private_ip
  }
}

output "web_instance_ids" {
  value = {
    for k, v in aws_instance.web :
    k => v.id
  }
}

output "ssh_bastion_command" {
  value = "ssh -i ~/.ssh/id_rsa -A ec2-user@${aws_eip.bastion.public_ip}"
}
