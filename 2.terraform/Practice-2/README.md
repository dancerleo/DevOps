На момент работы зона B не была доступна

Задание 1

- Инициализируйте проект, выполните код. Исправьте намеренно допущенные синтаксические ошибки. Ищите внимательно, посимвольно. Ответьте, в чём заключается их суть.  
-- platform_id = "standard-v3": не существует такой платформы  
-- core_fraction = 5: allowed core fractions: 20, 50, 100  
-- cores         = 2: allowed core number: 2, 4
- Ответьте, как в процессе обучения могут пригодиться параметры preemptible = true и core_fraction=5 в параметрах ВМ.  
-- в процесе обучения не нужны полные мощности ВМ на постоянное время. Всё для экономии денежных ресурсов, чтобы не переплачивать за неиспользуемый ресурс ВМ (автоматическое выключение ВМ и выделение только некоторого процента мощностей ВМ)

Задание 2

-- Подтверждающий скрин в папке task2

Задание 3

-- Подтверждающий скрин в папке task3

Задание 4

-- Подтверждающий скрин в папке task4, файл output.tf в репозитории

Задание 5

-- Подтверждающий скрин в папке task5

Задание 6

-- Файлы созданы, terraform plan: Terraform has compared your real infrastructure against your configuration and found no differences, so no changes are needed.


Задание 7

- Напишите, какой командой можно отобразить второй элемент списка test_list.  
-- local.test_list[1]
- Найдите длину списка test_list с помощью функции length(<имя переменной>).  
-- length(local.test_list)
- Напишите, какой командой можно отобразить значение ключа admin из map test_map.  
-- local.test_map["admin"]
- Напишите interpolation-выражение, результатом которого будет: "John is admin for production server based on OS ubuntu-20-04 with X vcpu, Y ram and Z virtual disks", используйте данные из переменных test_list, test_map, servers и функцию length() для подстановки значений.  
-- "${local.test_map["admin"]} is ${keys(local.test_map)[0]} for ${local.test_list[2]} server based on OS ${local.servers[local.test_list[2]].image} with ${local.servers[local.test_list[2]].cpu} vcpu, ${local.servers[local.test_list[2]].ram} ram and ${length(local.servers[local.test_list[2]].disks)} virtual disks."

Задание 8

- Напишите и проверьте переменную test и полное описание ее type в соответствии со значением из terraform.tfvars  
```  
variable "test"{
    description = "test test"
    type = list(map(list(string)))
}
```
- Напишите выражение в terraform console, которое позволит вычленить строку "ssh -o 'StrictHostKeyChecking=no' ubuntu@62.84.124.117" из этой переменной.    
-- var.test[0]["dev1"][0]