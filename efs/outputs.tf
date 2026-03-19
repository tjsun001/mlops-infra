output "efs_id" {
  value = aws_efs_file_system.postgres.id
}

output "efs_sg_id" {
  value = aws_security_group.efs.id
}
