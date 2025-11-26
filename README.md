# Prueba Coink API - .NET Core + PostgreSQL


### Capas del Proyecto

```
UserApi/
 src/
  UserApi.Api/              # Capa de Presentación -> controllers
  UserApi.Application/       # Lógica de Aplicación (Services, DTOs, validacion)
  UserApi.Domain/           # Capa de Dominio (Entities, Interfaces)
  UserApi.Infrastructure/   # Infraestructura (Repositories, Database)
```

##  Requisitos Previos

- Docker Desktop
- .NET SDK 10 (opcional, solo para desarrollo local)

##  Instalación y Ejecución

### Opción 1: Con Docker Compose (Recomendado)

```bash
# Clonar o navegar al directorio del proyecto
cd UserApi

# Construir y ejecutar los contenedores
docker-compose up -d --build

# Verificar que los servicios están corriendo
docker-compose ps

# Ver logs
docker-compose logs -f api
```



### Opción 2: Desarrollo Local

```bash
# Iniciar solo PostgreSQL
docker-compose up -d postgres

# Restaurar paquetes
dotnet restore

# Ejecutar la API
cd src/UserApi.Api
dotnet run
```

##  Endpoints de la API

### Base URL
```
http://localhost:5000/api/users
```


**Validaciones**:
**Nombre**: Requerido, 2-100 caracteres, solo letras y espacios
 **Teléfono**: Requerido, formato válido (internacional o local), máximo 15 caracteres
 **Dirección**: Requerida, 5-200 caracteres



### Crear Usuario
```bash
curl -X POST http://localhost:5000/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "venancio prada",
    "telefono": "+573221234567",
    "direccion": "Calle 123 #45-67, Bogotá"
  }'
```
## 🗄️ Base de Datos

### Stored Procedures Implementados


 **sp_get_all_users**: Lista todos los usuarios
 **sp_create_user**: Crea un nuevo usuario


### Conexión a PostgreSQL

```bash
# Conectar al contenedor de PostgreSQL
docker exec -it userapi_postgres psql -U postgres -d userdb

# Listar usuarios
SELECT * FROM users;

# Ejecutar stored procedure
SELECT * FROM sp_get_all_users();
```

##  Comandos Útiles

### Docker
```bash
# Ver logs de la API
docker-compose logs -f api

# Ver logs de PostgreSQL
docker-compose logs -f postgres

# Reiniciar servicios
docker-compose restart

# Detener servicios
docker-compose down

# Limpiar todo (incluyendo volúmenes)
docker-compose down -v
```

### .NET
```bash
# Compilar solución
dotnet build

# Limpiar build
dotnet clean

# Restaurar paquetes
dotnet restore
```
