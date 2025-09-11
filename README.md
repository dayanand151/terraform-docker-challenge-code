# Terraform Docker Challenge Code

This repository contains the solution for a Docker + Terraform based challenge that sets up a LAMP-style stack with multiple inter-connected containers. The goal is to use Terraform to define and manage Docker resources: network, volumes, images/containers, ports, and environment variables — all as code.

---

## Components

The infrastructure defined in this repo includes:

- A **Docker network** (`my_network`) to which all containers belong.  
- A **MariaDB** container (`db`) using a `mariadb:challenge` image, exposing MySQL on port 3306, with data persisted via a Docker volume.  
- A **phpMyAdmin** container (`db_dashboard`) to administer the MariaDB database, linked (deprecated style) to the `db` container, and exposing phpMyAdmin on port 8081.  
- A **webserver** container (`webserver`) using a `php-httpd:challenge` image, serving web content from a host directory (bind-mounted) at `/var/www/html` inside the container, exposed on port 80.  

---

## Key Features

- **Infrastructure as Code (IaC):** All Docker resources (network, volume, containers) are managed declaratively with Terraform.  
- **Persistent storage:** MariaDB data is preserved across restarts via a Docker volume.  
- **Inter-container connectivity:** phpMyAdmin linked to the MariaDB container for database administration (using `links`, even though it's deprecated).  
- **Host bind mount:** Web content lives on the host machine and is served by the webserver container.  
- **Explicit dependencies:** Uses Terraform’s `depends_on` so containers start in the required order.  

---

## Prerequisites

- Docker installed and running on the host system.  
- Terraform installed (version compatible with the Docker provider used).  
- Proper permissions for accessing the Docker daemon and the host path for content bind-mount.  

---

## Usage

1. **Clone this repository**

   ```bash
   git clone https://github.com/dayanand151/terraform-docker-challenge-code.git
   cd terraform-docker-challenge-code
Initialize Terraform

bash
Copy code
terraform init
Review the plan

bash
Copy code
terraform plan
Apply it

bash
Copy code
terraform apply
Validate setup

Access the web content at http://localhost:80 (assuming local host).

Access phpMyAdmin via http://localhost:8081 and confirm it connects to the simple-website database.

Cleanup

bash
Copy code
terraform destroy
Directory / File Layout
main.tf — Terraform configuration defining all Docker resources.

Any .tf files for provider/network/image/container/volume if separated.

Possibly variables or output files (if parameterized).

Notes / Caveats
The links parameter for inter-container connectivity is deprecated in Docker; using Docker networks is preferred for production.

The host bind mount for web content assumes the host directory exists and permissions allow Docker to read from it.

Be aware of using image IDs vs image names/tags; builds may create images locally, and using image_id from docker_image resources ensures the container uses the just-built image.

Contribution
Contributions, improvements, and feedback are welcome! If you spot any issues, feel free to open an issue or submit a pull request.

Author
Dayanand151
