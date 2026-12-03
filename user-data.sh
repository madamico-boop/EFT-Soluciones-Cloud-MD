#!/bin/bash
set -e

dnf install -y httpd

aws s3 cp s3://md-soluciones-cloud-eft-2026/estilos.css /var/www/html/estilos.css

cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Examen Soluciones Cloud - MD</title>
    <link rel="stylesheet" href="estilos.css">
</head>
<body>
    <h1>Soluciones Cloud - MD</h1>
    <h2>Evaluacion Final Transversal</h2>
    <p>Arquitectura de tres capas en AWS</p>
    <p>Servidor: $(hostname)</p>
    <p>Servidor web operativo</p>
    <p>Recursos estaticos almacenados en Amazon S3</p>
</body>
</html>
EOF

systemctl enable --now httpd
