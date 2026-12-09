variable "application_name" {
  type        = string
  description = "Name of the application"
}

variable "account_ids" {
  type = set(string)
}

variable "region" {

}