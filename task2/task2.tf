terraform {
  required_providers {
    dockercompose = {
      source  = "xRizur/dockercompose"
      version = "~> 1.0"
    }
  }
}

resource "dockercompose_stack" "week5" {
    name = "week5-task2"

    remove_volumes_on_destroy = true

    service {
        name = "jenkins"
        image = "jenkins/jenkins:2.573"
        container_name = "jenkins-server"
        restart = "unless-stopped"

        environment = {
            JAVA_OPTS = "-Djenkins.install.runSetupWizard=false"
        }

        volumes = ["week5_jenkins:/var/jenkins_home"]

        networks = ["jenkins_network"]
    }

    service {
        name = "nginx"
        image = "nginx:1.31"
        container_name = "nginx-reverse-proxy"
        restart = "unless-stopped"

        depends_on = ["jenkins"]

        volumes = ["${abspath(path.module)}/nginx/nginx.conf:/etc/nginx/nginx.conf:ro"]

        ports = ["80:80"]

        networks = ["jenkins_network"]
    }

    volume {
        name = "week5_jenkins"
    }

    network {
        name = "jenkins_network"
        driver = "bridge"
    }
  
}