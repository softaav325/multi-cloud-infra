одулей# Ansible Role: GitLab
Folders:
default - define default variables
heandlers - handler, restart grafana and set permissions for the folder and nested files (grafana dashboards) /var/lib/grafana/dashboards when dashboards change (listen).
tasks - main installation tasks:
 - Load variables (IP address) from vars/ipgrafana.yml:
 - Copy dashboard from files folder for monitoring instances where node exporter is installed
 - Run tasks from preflight.yml - check for the existence of a grafana user and its password
 - Run installation install.yml
    - update apt in a loop until the result (variable _pre_update_apt_cache) is true
    - remove old grafana packages
    - clear apt cache if old packages were found
    - install dependencies (apt-transport-https (package for https usage in apt), adduser, musl (packages for grafana), libfontconfig1 (font library)), download grafana package from yandex bucket.
    - download grafana repository
    - install grafana package and restart
    - remove package if installation is successful
 - Run configure.yml file for grafana settings
     - create folders for grafana
     - copy configuration file
     - start grafana system unit
 - start grafana
 - Run dashboards.yml - check for dashboard files in json format in the dashboard folder or specified in the grafana_dashboards variable and install them
templates - template with grafana configuration file
vars - file with ip address ipgrafana (written via local exec terraform)

  - configure grafana /etc/grafana/grafana.ini:
    [paths] - log paths
    [server] - not specified, grafana will be available on all interfaces

  - create folders for grafana

  - create socket

   (- or =) depending on the operating system type RedHat or Debian. Required for gitlab installation
   - Determine in a variable if gitlab is installed or not (configuration and binary)
   - Install GitLab dependencies: openssh-server, curl, openssl (for certificate generation), tzdata (time zones)
   - If OS is Debian, install the key management package
   - Download the gitlab-ee (extended version of gitlab) repository installation script, with certificate validity check, provided that gitlab is not installed
   - Run this repository installation script, provided that gitlab is not installed (the script execution result will be determined in the output variable)
   - Determine the name of the GitLab repository package (with variable substitution depending on the operating system type)
   - Launch GitLab installation provided that gitlab is not installed
   - Update GitLab configuration
   - Create a folder for gitlab certificates (with permissions only for the owner)
   - Create a private key and GitLab certificate (for one year), save them in the created folder (if the certificate exists, the task will not be executed)
   - copy gitlab configuration from gitlab.rb.j2 file (permissions only for the owner) and restart the service (if changes occurred)
   gitlab.rb.j2 :

templates - contains the gitlab configuration file gitlab.rb.j2

vars - sets the value of the variable - or = depending on the operating system type ()
