# AgendaTurnos - Portafolio DevOps 8

**Autor:** Elias Bracho  
**Proyecto:** DevOps 8  
**Aplicación:** AgendaTurnos  
**Repositorio:** https://github.com/MrElais/elias-bracho-devops-8

## 1. Descripción del proyecto

AgendaTurnos es un portal web demostrativo para consultar información sobre especialidades médicas, revisar horarios de atención y visualizar un formulario de solicitud de horas médicas.

Este proyecto forma parte de un portafolio técnico DevOps, cuyo objetivo es aplicar prácticas de integración continua, despliegue controlado, monitoreo, evaluación del desempeño y mejora continua.

Para su desarrollo se utilizan Docker, Docker Compose, Nginx, Git, GitHub y GitHub Actions.

## 2. Funcionalidades

- Visualización de especialidades médicas.
- Consulta de horarios de atención simulados.
- Formulario demostrativo de solicitud de horas.
- Página de verificación del servicio web.
- Favicon personalizado.
- Página de error 404 personalizada mediante Nginx.
- Healthcheck para comprobar el estado del contenedor.
- Pruebas HTTP automatizadas mediante GitHub Actions.

**Importante:** Los horarios son demostrativos. El formulario no procesa ni almacena solicitudes reales. La aplicación no utiliza una base de datos ni gestiona reservas médicas efectivas.

## 3. Tecnologías utilizadas

- HTML5.
- CSS3.
- Docker.
- Docker Compose.
- Nginx.
- Git y GitHub.
- GitHub Actions.
- Actionlint para validación estática del workflow.

## 4. Estructura del proyecto

```text
Elias-Bracho-DevOps-8/
├── .github/
│   └── workflows/
│       └── ci-cd.yml
├── nginx/
│   └── default.conf
├── src/
│   ├── assets/
│   │   └── favicon.svg
│   ├── index.html
│   ├── styles.css
│   ├── verificacion.html
│   └── 404.html
├── Dockerfile
├── compose.yaml
├── .gitignore
└── README.md
```

## 5. Requisitos previos

Para ejecutar el proyecto localmente se necesita:

- Docker Desktop instalado y en ejecución.
- Docker Compose disponible.
- Git instalado, si se desea clonar el repositorio.

## 6. Instalación y ejecución

### 6.1 Clonar el repositorio

```bash
git clone https://github.com/MrElais/elias-bracho-devops-8.git
```

### 6.2 Ingresar a la carpeta del proyecto

```bash
cd elias-bracho-devops-8
```

### 6.3 Construir la imagen e iniciar el servicio

```bash
docker compose up -d --build
```

### 6.4 Comprobar el estado del contenedor

```bash
docker compose ps
```

El servicio utiliza un Healthcheck que consulta la página principal de Nginx. Cuando la comprobación se realiza correctamente, Docker muestra el estado `healthy`.

## 7. Acceso a la aplicación

Una vez iniciado el servicio, se puede acceder desde el navegador:

- **Página principal:** http://localhost:8080
- **Página de verificación:** http://localhost:8080/verificacion.html
- **Página de error personalizada:** se muestra automáticamente al solicitar una ruta inexistente.

El servicio publica el puerto 80 del contenedor en el puerto 8080 del equipo local.

## 8. Verificación mediante solicitudes HTTP

Se pueden realizar comprobaciones desde PowerShell utilizando `curl.exe`:

```powershell
curl.exe -I http://localhost:8080/
curl.exe -I http://localhost:8080/verificacion.html
curl.exe -I http://localhost:8080/ruta-inexistente
```

Resultados esperados:

| Recurso | Código HTTP esperado |
|---|---:|
| Página principal | 200 |
| Página de verificación | 200 |
| Ruta inexistente | 404 |

La ruta inexistente conserva el código HTTP 404, pero Nginx presenta una página de error personalizada.

## 9. Monitoreo del contenedor

Para consultar los registros del servicio:

```bash
docker logs --tail 50 agendaturnos-web
```

Para consultar el consumo de recursos:

```bash
docker stats --no-stream agendaturnos-web
```

Para revisar el estado de salud del contenedor:

```bash
docker inspect --format='{{.State.Health.Status}}' agendaturnos-web
```

Estas herramientas permiten observar eventos, respuestas HTTP, consumo de CPU y memoria, tráfico de red, operaciones de bloque y procesos.

## 10. Detener la aplicación

Para detener y eliminar el contenedor y la red creada por Docker Compose:

```bash
docker compose down
```

## 11. Integración y despliegue continuo (CI/CD)

El proyecto implementa un pipeline mediante GitHub Actions, definido en:

`.github/workflows/ci-cd.yml`

El flujo se compone de tres jobs:

### Build - Construcción

- Obtiene el código fuente del repositorio.
- Construye la imagen Docker de AgendaTurnos.

### Test - Validación

- Comprueba la existencia de los archivos principales.
- Construye una imagen para pruebas.
- Verifica el contenido de la imagen.
- Inicia un contenedor temporal.
- Ejecuta pruebas HTTP sobre las páginas principales y una ruta inexistente.
- Comprueba las respuestas HTTP 200 y 404.
- Limpia el contenedor de pruebas al finalizar.

### Deploy - Despliegue simulado

- Valida la configuración de Docker Compose.
- Ejecuta el servicio en un entorno controlado de desarrollo.
- Comprueba el estado del servicio.
- Detiene el entorno al finalizar.

El pipeline se activa mediante eventos `push` y `pull_request` dirigidos a la rama `main`.

El job Deploy está condicionado a que el evento corresponda a un `push` sobre `main` y a que sus dependencias hayan finalizado correctamente. Por ello, en los Pull Requests el despliegue se omite.

## 12. Seguridad

El repositorio no debe contener contraseñas, tokens, claves privadas, credenciales ni datos personales o sensibles.

La aplicación utiliza información demostrativa y no procesa solicitudes médicas reales.

## 13. Alcance y limitaciones

AgendaTurnos corresponde a una aplicación web demostrativa de contenido estático.

No cuenta con:

- Conexión a bases de datos.
- Autenticación de usuarios.
- Procesamiento real de reservas.
- Integración con sistemas médicos externos.
- Despliegue en infraestructura productiva.

El despliegue implementado mediante GitHub Actions es simulado y controlado en un entorno de desarrollo.

## 14. Control de versiones

El proyecto utiliza Git para gestionar los cambios del código fuente y GitHub para mantener el repositorio remoto.

Las modificaciones se organizan mediante ramas de trabajo y Pull Requests, permitiendo validar los cambios mediante GitHub Actions antes de incorporarlos a la rama principal.

## 15. Autor

**Elias Bracho**  
Portafolio técnico DevOps 8  
Repositorio: https://github.com/MrElais/elias-bracho-devops-8
