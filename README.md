# EFT Soluciones Cloud - MD

## Descripción

Proyecto desarrollado para la Evaluación Final Transversal
de Soluciones Cloud de Duoc UC.

El objetivo es implementar un sitio web en AWS mediante
una arquitectura escalable, segura y de alta disponibilidad.

## Servicios utilizados

- Amazon VPC
- Amazon EC2
- Application Load Balancer
- Amazon EC2 Auto Scaling
- Amazon S3
- AWS IAM
- Amazon EBS

## Implementación

- Dos zonas de disponibilidad.
- Dos subredes públicas y dos privadas.
- Dos instancias EC2 con Apache.
- Balanceo de carga HTTP.
- Escalamiento automático.
- Almacenamiento privado de recursos estáticos en S3.
- Acceso a S3 mediante un perfil IAM.

## Limitaciones del laboratorio

La creación de Amazon RDS fue denegada por las políticas
de permisos de AWS Academy, tanto en Multi-AZ como Single-AZ.

La actualización de instancias mediante Instance Refresh
también fue bloqueada por una política SCP.

La integración entre EC2 y S3 fue validada correctamente
en una instancia. Se creó una nueva versión de la plantilla
de lanzamiento para automatizar dicha integración.

## Acceso al sitio web

http://md-alb-web-1434515208.us-east-1.elb.amazonaws.com

## Autor

Matías D'Amico
