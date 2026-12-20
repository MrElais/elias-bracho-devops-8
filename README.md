# AgendaTurnos - Portafolio DevOps 8

**Autor:** Elias Bracho  
**Proyecto:** DevOps 8  
**Aplicación:** AgendaTurnos

## 1. Descripción del proyecto

AgendaTurnos es un portal web demostrativo para consultar información sobre especialidades médicas, revisar horarios de atención y visualizar un formulario de solicitud de horas médicas.

El proyecto se desarrolla como parte de un portafolio técnico DevOps, cuyo objetivo es implementar un flujo de integración y despliegue continuo (CI/CD), utilizando Docker, Docker Compose y GitHub Actions.

## 2. Funcionalidades

- Visualización de especialidades médicas.
- Consulta de horarios de atención simulados.
- Formulario demostrativo de solicitud de horas.
- Página de verificación de disponibilidad del recurso web.
- Ejecución mediante un contenedor Docker.

**Importante:** Los horarios son demostrativos. El formulario no procesa ni almacena solicitudes reales.

## 3. Tecnologías utilizadas

- HTML5
- CSS3
- Docker
- Docker Compose
- Nginx
- Git y GitHub
- GitHub Actions

## 4. Estructura del proyecto

```text
Elias-Bracho-DevOps-8/
├── src/
│   ├── index.html
│   ├── styles.css
│   └── verificacion.html
├── .github/
│   └── workflows/
│       └── ci-cd.yml
├── Dockerfile
├── compose.yaml
├── .gitignore
└── README.md
```

## 5. Requisitos previos

Para ejecutar el proyecto localmente se necesita:

- Docker Desktop instalado y en ejecución.
- Docker Compose disponible.
- Git (opcional, para clonar el repositorio).

## 6. Instalación y ejecución

Clonar el repositorio:

```bash
git clone URL_DEL_REPOSITORIO
```

Ingresar a la carpeta del proyecto:

```bash
cd elias-bracho-devops-8
```

Construir la imagen e iniciar el servicio:

```bash
docker compose up -d --build
```

Comprobar el estado del contenedor:

```bash
docker compose ps
```

## 7. Acceso a la aplicación

Una vez iniciado el servicio, se puede acceder desde el navegador:

- Página principal: http://localhost:8080
- Página de verificación: http://localhost:8080/verificacion.html

## 8. Detener la aplicación

Para detener y eliminar el contenedor y la red creada por Docker Compose:

```bash
docker compose down
```

## 9. Integración y despliegue continuo

El proyecto contempla un pipeline CI/CD mediante GitHub Actions, organizado en procesos independientes de construcción (build), pruebas (test) y despliegue simulado (deploy).

El flujo permitirá verificar los cambios del código y controlar las condiciones de ejecución del despliegue.

## 10. Seguridad

El repositorio no debe contener contraseñas, tokens, claves privadas, credenciales ni datos personales o sensibles.

## 11. Alcance del proyecto

AgendaTurnos corresponde a una aplicación demostrativa con contenido estático. No cuenta con conexión a bases de datos, autenticación ni procesamiento real de reservas médicas.

## 12. Control de versiones

El proyecto utiliza Git para gestionar los cambios del código fuente
y GitHub para mantener el repositorio remoto.

Las modificaciones se organizan mediante ramas de trabajo y
Pull Requests, permitiendo validar los cambios antes de incorporarlos
a la rama principal.