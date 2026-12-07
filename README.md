# lab-sistemas-24x7

Laboratorio práctico de administración de sistemas, monitorización con Prometheus y Grafana sobre Docker, infraestructura como código con Terraform y scripts de soporte 24x7 en PowerShell.

## Componentes del proyecto
- **docker-compose.yml**: Levanta los contenedores de Prometheus (puerto 9090), Grafana (puerto 3000) y el emulador AWS local MiniStack (puerto 4566).
- **prometheus.yml**: Configuración de recolección de métricas.
- **scripts/chequeo_sistema.ps1**: Revisa espacio en disco, contenedores Docker activos y puertos abiertos.
- **scripts/registro_incidencias.ps1**: Detecta caídas de servicios o falta de espacio y guarda el fallo en `incidencias.log`.
- **infra-aws/main.tf**: Aprovisiona con Terraform (`hashicorp/aws`) el bucket S3 `lab-sistemas-24x7-bucket` y la cola SQS `lab-sistemas-24x7-cola` en el endpoint local.
- **subir_incidencias_s3.ps1**: Envía `incidencias.log` con marca de tiempo al bucket S3 local (`http://localhost:4566/lab-sistemas-24x7-bucket`).

## Cómo usarlo
1. Arrancar los contenedores: `docker compose up -d`
2. Revisar el sistema: `.\scripts\chequeo_sistema.ps1`
3. Vigilar incidencias: `.\scripts\registro_incidencias.ps1`
4. Desplegar infraestructura AWS local: `cd .\infra-aws && terraform init && terraform apply`
5. Subir incidencias al bucket S3 local: `.\subir_incidencias_s3.ps1`


## Evidencias del laboratorio
<img width="721" height="408" alt="Captura de pantalla 2026-11-25 104841" src="https://github.com/user-attachments/assets/6f12ec1c-b181-4920-94a2-b1346d7b5174" />
<img width="959" height="182" alt="Captura de pantalla 2026-11-25 111008" src="https://github.com/user-attachments/assets/4407c788-9a29-4b28-bc55-f110bb6a1902" />
<img width="905" height="226" alt="Captura de pantalla 2026-11-25 110649" src="https://github.com/user-attachments/assets/05a3b365-4480-4735-87e9-72bed4303809" />
<img width="787" height="85" alt="Captura de pantalla 2026-12-07 185146" src="https://github.com/user-attachments/assets/37b77bb9-e5b6-4076-8980-3d20e2a88d66" />
<img width="858" height="130" alt="Captura de pantalla 2026-12-07 184836" src="https://github.com/user-attachments/assets/b8341631-aa63-4c6e-b244-3d821d031c1b" />




