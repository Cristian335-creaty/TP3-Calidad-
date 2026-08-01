# Kubernetes Canary Release Demo

Demostracion practica de un despliegue canary sobre Kubernetes usando Minikube y el ingress controller de NGINX, con scripts de apoyo para validar el reparto de trafico entre versiones.

## Objetivo

Mostrar como desplegar dos versiones de una misma aplicacion (v1 y v2) y controlar de forma progresiva el porcentaje de trafico que recibe cada version a traves de anotaciones de canary en el ingress, simulando un release gradual y seguro.

## Tecnologias

Kubernetes, Minikube, Docker, NGINX Ingress Controller y PowerShell para los scripts de prueba.

## Estructura del proyecto

El contenido principal esta en la carpeta canary-release, que incluye las imagenes de las aplicaciones v1 y v2, los manifiestos de deployments y services para cada version, el manifiesto de ingress con la configuracion de canary, y scripts en la carpeta tools para ejecutar pruebas escalonadas de trafico.

## Requisitos previos

Minikube, kubectl y Docker instalados localmente.

## Pasos generales

Iniciar Minikube y habilitar el addon de ingress, construir las imagenes de las versiones v1 y v2, aplicar los manifiestos de deployments, services e ingress, agregar una entrada en el archivo hosts apuntando al dominio de prueba hacia la IP de Minikube, y ejecutar el script de pruebas escalonadas para verificar la distribucion de trafico entre versiones.

## Autor

Cristian Fernando Gil Caro
