resource "aws_instance" "this" {
    for_each = var.instances

    ami = each.value.ami 
    instance_type = each.value.instance_type

    subnet_id = each.value.subnet_id
    vpc_security_groups_ids = each.value.security_group_ids 
    associate_public_ip_address = each.value.associate_public_ip

    iam_instance_profile = lookup(each.value, "iam_instance_profile", null) 
    user_data = lookup(each.value, "user_data", null)

    dynamic "root_block_device"{
        for_each = lookup(each.value, "root_block_device", null) == null ? [] : [each.value.root_block_device]

        content {
            volume_size = root_block_device.value.volume_size
            volume_type = root_block_device.value.volume_type
        }
    }
  tags = merge(
    var.base_tags,
    { Name = each.key },
    lookup(each.value, "tags", {})
  )


}