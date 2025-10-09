
## Question 1: PHP Skill with Security 

Instruction ::
- Unzip laravel-demo.zip file and setup the docker in you systems, then run docker-compose -d build command.
- Run "composer install"
- copy .env.example to .env file and change below data
    
DB_CONNECTION=mysql
DB_HOST=mysql
DB_PORT=3306
DB_DATABASE=laravel
DB_USERNAME=laravel
DB_PASSWORD=secret

SESSION_DRIVER=redis
CACHE_DRIVER=redis


- Run "php artisan migrate"


- Project URL : http://127.0.0.1:8000/register
- PHPMyAdmin : http://localhost:8081


## Question 2: RDBMS Skill with Security ::

select customers.customer_id, customers.name, customers.email, sum(orders.amount) as total_spent from customers left join orders on orders.customer_id = customers.customer_id where orders.order_date < now() and orders.order_date > '2024-01-01' group by orders.customer_id order by total_spent desc limit 5;

Add index into orders.order_date and orders.customer_id
