# Terraform - ДЗ

1. Create a local file containing random text, using 'local_file' terraform resource. Show Terraform code that was used, output of the `terraform init/validate/plan/apply`, and the file that was created.

Створив файл [`task1.tf`](./task1/task1.tf):
```terraform
resource "local_file" "file" {
    filename = "file.txt"
    content = "Random content"
}
```

Виконав команди:
- `terraform init`, яка завантажила провайдера для створення локальних файлів:
```
Initializing the backend...

Initializing provider plugins...
- Finding latest version of hashicorp/local...
- Installing hashicorp/local v2.9.0...
- Installed hashicorp/local v2.9.0 (signed by HashiCorp)

Terraform has created a lock file .terraform.lock.hcl to record the provider
selections it made above. Include this file in your version control repository
so that Terraform can guarantee to make the same selections by default when
you run "terraform init" in the future.

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.
```

- terraform plan, щоб переглянути, що буде зроблено:
```diff
Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with
the following symbols:
  + create

Terraform will perform the following actions:

  # local_file.file will be created
  + resource "local_file" "file" {
      + content              = "Random content"
      + content_base64sha256 = (known after apply)
      + content_base64sha512 = (known after apply)
      + content_md5          = (known after apply)
      + content_sha1         = (known after apply)
      + content_sha256       = (known after apply)
      + content_sha512       = (known after apply)
      + directory_permission = "0777"
      + file_permission      = "0777"
      + filename             = "file.txt"
      + id                   = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take exactly these actions
if you run "terraform apply" now.
```

- `terraform apply`, щоб створити ресурси:
```
Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with
the following symbols:
  + create

Terraform will perform the following actions:

  # local_file.file will be created
  + resource "local_file" "file" {
      + content              = "Random content"
      + content_base64sha256 = (known after apply)
      + content_base64sha512 = (known after apply)
      + content_md5          = (known after apply)
      + content_sha1         = (known after apply)
      + content_sha256       = (known after apply)
      + content_sha512       = (known after apply)
      + directory_permission = "0777"
      + file_permission      = "0777"
      + filename             = "file.txt"
      + id                   = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

local_file.file: Creating...
local_file.file: Creation complete after 0s [id=76906442cc38cd3edb82824bac053474a746e5ce]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.
```

- `terraform validate`, щоб перевірити синтаксис:
```
Success! The configuration is valid.
```

2. Using `dockercompose` Terraform, create the following stack
    2.1. Jenkins server, that listens on port 8080 (default)
    2.2. Nginx acting as reverse proxy, listens on port 80 and proxies requests to the Jenkins
    2.3. Both services are connected to the same docker network, the network's type is 'bridge'
    2.4. Here is the `dockercompose` Terraform provider's page: https://registry.terraform.io/providers/xRizur/dockercompose/latest/docs

Створив файл [`task2.tf`](./task2/task2.tf)

Використовував команди:
```shell
terraform init
terraform validate
terraform plan
terraform apply
terraform destroy
```

- Сторінка jenkins не доступна на пряму без реверс проксі, вона доступна тільки у внутрішній мережі docker

- Доступ досторінки має nginx, який знаходиться в одній мережі з jenkins server

- Доступ до сторінки можна отримати на порту 80:

![](img/jenkins-page-through-reverse-proxy.png)

- Для конфігурації nginx як реверс проксі було використано офіційну документацію jenkins:
https://www.jenkins.io/doc/book/system-administration/reverse-proxy-configuration-with-jenkins/reverse-proxy-configuration-nginx/

3. Using `aws` Terraform provider, create this:
    3.1. AWS EC2 instance, accessible by a public IP address, port 80 (HTTP)
    3.2. Nginx Web Server running on that instance, serving any static HTML page (like "Welcome to Nginx")
    3.3. Configuring TLS termination on that server and making it "HTTPS capable" will be a plus.

- Зареєструвався в AWS:

![](img/aws-successful-registration.png)

Файл [`task3.tf`](./task3/task3.tf)

Файл для встановлення nginx і його налаштування: [``]()
