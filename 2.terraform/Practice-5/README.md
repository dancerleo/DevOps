### Задание 1

ДЗ  
-- tflint  
terraform_required_providers, terraform_unused_declarations, terraform_module_pinned_source  
-- checkov  
CKV_TF_1: "Ensure Terraform module sources use a commit hash", CKV_TF_2: "Ensure Terraform module sources use a tag with a version number"

DEMO  
-- tflint  
terraform_required_providers, terraform_module_pinned_source, terraform_unused_declarations  
-- checkov  
CKV_TF_1: "Ensure Terraform module sources use a commit hash", CKV_TF_2: "Ensure Terraform module sources use a tag with a version number"

### Задание 2

Переносил работу на другой компьютер, поэтому запустил terraform apply. Файл состояния не было, поэтому создавался с нуля в бакете
![alt text](image.png)  
![alt text](image-1.png)  
![alt text](image-2.png)  
![alt text](image-3.png)  
А вот далее вопрос, потому что при команде console файл блокировки не создался, и есть возможность выполнять apply. Вроде, на вебинаре подобное поведение тоже было обнаружено  
![alt text](image-4.png)  

### Задание 3

https://github.com/dancerleo/DevOps/pull/2

### Задание 4

Переменные в директории task4


![alt text](image-5.png)  
![alt text](image-6.png)  
![alt text](image-7.png)