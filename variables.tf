variable "aws_region" {
  description = "Käytettävä AWS-alue"
  type        = string
}

variable "project_name" {
  description = "AWS-resurssien etuliitteenä käytettävä nimi"
  type        = string
  default     = "terraform-docker"
}

variable "vpc_cidr" {
  description = "VPC:lle osoitettu CIDR-lohko"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Julkisen aliverkon CIDR-lohko"
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2-instanssin tyyppi"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Olemassa olevan EC2-avainparin nimi"
  type        = string
}

variable "ssh_source_cidr" {
  description = "Lähdeosoite, joka saa yhdistää SSH:lla"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.ssh_source_cidr))
    error_message = "SSH-lähteen on oltava kelvollinen IPv4-CIDR-lohko."
  }
}

variable "root_volume_size" {
  description = "EC2-juurilevyn koko GiB"
  type        = number
  default     = 10

  validation {
    condition     = var.root_volume_size >= 8
    error_message = "EC2-juurilevyn on oltava vähintään 8 GiB."
  }
}

variable "application_port" {
  description = "Sovelluksen julkaisuportti"
  type        = number
  default     = 80
}

variable "docker_image" {
  description = "Käytettävä Docker-kuva"
  type        = string
  default     = "nginx:latest"
}