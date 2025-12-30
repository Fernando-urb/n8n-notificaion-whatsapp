# 🚀 n8n Development Environment

Este directorio contiene la configuración de Docker para ejecutar n8n localmente y asegurar la **persistencia de datos**.

## 📁 Estructura

```
n8n_dev/
├── docker-compose.yml    # Configuración de Docker
├── n8n_data/            # 📂 CARPETA DE DATOS (se crea automáticamente)
│   ├── .n8n/
│   │   ├── workflows/   # Tus workflows
│   │   ├── credentials/ # Credenciales encriptadas
│   │   └── config/      # Configuraciones
│   └── database.sqlite  # Base de datos de n8n
└── README.md            # Este archivo
```

## 🔧 Uso

### 1. Iniciar n8n

```bash
cd n8n_dev
docker-compose up -d
```

### 2. Ver logs

```bash
docker-compose logs -f
```

### 3. Detener n8n

```bash
docker-compose down
```

### 4. Reiniciar n8n

```bash
docker-compose restart
```

## 💾 Persistencia de Datos

### ¿Por qué mis datos se guardan ahora?

El `docker-compose.yml` está configurado con un **volumen persistente**:

```yaml
volumes:
  - ./n8n_data:/home/node/.n8n
```

Esto significa que **TODOS tus datos** (workflows, credenciales, configuraciones) se guardan en la carpeta `n8n_data/` en tu computadora, **NO dentro del contenedor**.

### ✅ Ventajas:

- ✅ **Persiste después de reiniciar** la computadora
- ✅ **Persiste después de detener** el contenedor
- ✅ **Persiste después de actualizar** la imagen de n8n
- ✅ **Puedes hacer backup** fácilmente

## 🔒 Backup de tus Workflows

### Opción 1: Backup Manual (Recomendado)

```bash
# Crear backup
cd n8n_dev
tar -czf n8n-backup-$(date +%Y%m%d).tar.gz n8n_data/

# Restaurar backup
tar -xzf n8n-backup-20250130.tar.gz
```

### Opción 2: Exportar desde n8n UI

1. Ve a http://localhost:5678
2. Settings → Workflows
3. Click en "Download"
4. Guarda el archivo JSON

### Opción 3: Backup Automático con Script

Crea un archivo `backup.sh`:

```bash
#!/bin/bash
BACKUP_DIR="./backups"
DATE=$(date +%Y%m%d-%H%M%S)

mkdir -p $BACKUP_DIR
tar -czf "$BACKUP_DIR/n8n-backup-$DATE.tar.gz" ./n8n_data
echo "✅ Backup creado: $BACKUP_DIR/n8n-backup-$DATE.tar.gz"

# Mantener solo los últimos 7 backups
ls -t $BACKUP_DIR/*.tar.gz | tail -n +8 | xargs -r rm
```

Ejecuta:

```bash
chmod +x backup.sh
./backup.sh
```

## 🔍 Verificar que los Datos Persisten

### Prueba:

1. **Crea un workflow** en n8n (http://localhost:5678)
2. **Detén el contenedor**:
   ```bash
   docker-compose down
   ```
3. **Verifica que la carpeta existe**:
   ```bash
   ls -la n8n_data/
   ```
   Deberías ver archivos y carpetas
4. **Reinicia el contenedor**:
   ```bash
   docker-compose up -d
   ```
5. **Ve a n8n** → Tu workflow debería estar ahí ✅

## ⚠️ Importante

### NO subas `n8n_data/` a Git

La carpeta `n8n_data/` contiene:

- ⚠️ **Credenciales** (encriptadas, pero mejor no subirlas)
- ⚠️ **Datos sensibles** de tus integraciones
- ⚠️ **Tokens de API**

Por eso está en `.gitignore`

### Hacer Backup Antes de Actualizar

Cuando actualices la imagen de n8n:

```bash
# 1. Hacer backup
./backup.sh

# 2. Actualizar imagen
docker-compose pull
docker-compose up -d
```

## 🐛 Troubleshooting

### Problema: No puedo acceder a n8n

**Solución:**

```bash
# Verificar que el contenedor esté corriendo
docker ps

# Ver logs
docker-compose logs -f n8n
```

### Problema: Los datos no persisten

**Solución:**

```bash
# Verificar permisos de la carpeta
ls -la n8n_data/

# Si no existe, créala manualmente
mkdir -p n8n_data

# Reinicia el contenedor
docker-compose down
docker-compose up -d
```

### Problema: Error de permisos

**Solución (Linux/Mac):**

```bash
sudo chown -R 1000:1000 n8n_data/
```

**Solución (Windows):**

- No suele haber problemas de permisos
- Si hay, ejecuta Docker Desktop como administrador

## 📚 Recursos

- [Documentación oficial de n8n](https://docs.n8n.io/)
- [n8n Community](https://community.n8n.io/)
- [Guía de integración con WhatsApp](../INTEGRATION_N8N_WHATSAPP.md)

## 🔄 Actualizar n8n

```bash
# Detener contenedor
docker-compose down

# Descargar última versión
docker-compose pull

# Iniciar con nueva versión
docker-compose up -d

# Verificar versión
docker exec n8n_dev n8n --version
```

---

**✅ Con esta configuración, tus workflows y datos están seguros y persistirán incluso después de reiniciar tu computadora.**
