Run the command ansible-playbook -i ../terraform/inventory.ini main.yml, using the file obtained from terraform.
(Disable fingerprint verification before the first run of the playbook)

Playbook description:
 - Roles are launched for installation and configuration:
    - nodeexporter - on all hosts, for monitoring all hosts
    - docker - on service and infra hosts - to run the docker image. Loadbalancer forwards traffic to these two hosts
    - grafana - on the grafana host
    - prometheus - on the prometheus host
 - User ubuntu is added to the docker group
 - Dependencies for working with containerized applications are installed: python3-pip, and via pip - docker, docker-compose
 - Files are copied to the instance with file permissions (704); read access for all groups is required for the index.html file
 - The dockerhabaav/mywebnginx image is launched with the (Release) tag passed via the pipeline on port 80
 - The updated index.html is copied into the running docker container; the -a option specified during copying preserves file permissions (to more clearly demonstrate the work of the loadBalancer).
