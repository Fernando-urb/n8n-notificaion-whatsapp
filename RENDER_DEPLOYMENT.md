# 🚀 Guía de Deployment de n8n en Render.com

## 📋 Prerequisitos

- Cuenta en Render.com
- Backend ya desplegado en Render
- Credenciales de Twilio listas

---

## 🔧 Paso 1: Preparar los Archivos

Ya tienes estos archivos listos:

- ✅ `n8n_dev/Dockerfile` - Configuración de Docker para n8n
- ✅ `n8n_dev/workflow-whatsapp-order-notifications.json` - Tu workflow

---

## 🌐 Paso 2: Crear el Servicio en Render

### 2.1. Crear Nuevo Web Service

1. **Ve a Render Dashboard:** https://dashboard.render.com/
2. **Click en "New +"** → **"Web Service"**
3. **Conecta tu repositorio** (GitHub/GitLab)
4. **Selecciona tu repo** del proyecto

### 2.2. Configuración del Servicio

**Name:** `n8n-automation` (o el que prefieras)

**Region:** Oregon (o el mismo que tu backend)

**Branch:** main (o tu rama principal)

**Root Directory:** `n8n_dev`

**Environment:** **Docker**

**Dockerfile Path:** `./Dockerfile`

**Plan:** Free (para empezar)

### 2.3. Variables de Entorno

Agrega estas variables de entorno en Render:

```
N8N_HOST=n8n-automation-xxxx.onrender.com
N8N_PORT=5678
N8N_PROTOCOL=https
WEBHOOK_URL=https://n8n-automation-xxxx.onrender.com/
EXECUTIONS_MODE=regular
EXECUTIONS_DATA_SAVE_ON_ERROR=all
EXECUTIONS_DATA_SAVE_ON_SUCCESS=all
GENERIC_TIMEZONE=America/Argentina/Buenos_Aires
```

**Importante:** Reemplaza `n8n-automation-xxxx.onrender.com` con la URL real que Render te asigne.

---

## 💾 Paso 3: Configurar Persistencia de Datos

En Render, para que tus workflows persistan:

1. **En la configuración del servicio** → **"Disks"**
2. **Add Disk:**
   - **Name:** `n8n-data`
   - **Mount Path:** `/home/node/.n8n`
   - **Size:** 1 GB

Esto asegura que tus workflows y credenciales no se pierdan al reiniciar.

---

## 🚀 Paso 4: Deploy

1. **Click en "Create Web Service"**
2. **Render comenzará a hacer build** (tarda 2-5 minutos)
3. **Espera a que el estado sea "Live"** ✅

---

## 🔐 Paso 5: Configuración Inicial de n8n

### 5.1. Primera Vez

1. **Ve a la URL de tu servicio:** `https://n8n-automation-xxxx.onrender.com`
2. **Crea tu cuenta de admin** (primera vez)
3. **Guarda bien las credenciales**

### 5.2. Importar tu Workflow

1. **En n8n, click en "+" (nuevo workflow)**
2. **Click en el menú** (☰ arriba izquierda)
3. **Import from File**
4. **Selecciona:** `workflow-whatsapp-order-notifications.json`
5. **Click "Import"**

### 5.3. Configurar Credenciales de Twilio

1. **Click en el nodo "Send WhatsApp via Twilio"**
2. **Click en "Create New Credentials"**
3. **Completa:**
   - **Credential Name:** Twilio Account
   - **Account SID:** Tu Account SID de Twilio
   - **Auth Token** Tu Auth Token de Twilio
4. **Save**

### 5.4. Configurar el Nodo de Código

1. **Click en el nodo "Prepare WhatsApp Message"**
2. **Verifica** que el código acceda a `$input.item.json.body`
3. **Save**

### 5.5. Activar el Workflow

1. **Click en el switch "Inactive"** (arriba a la derecha)
2. **Cambiará a "Active"** ✅
3. **¡Workflow listo!**

---

## 🔗 Paso 6: Actualizar el Backend

### 6.1. En Render Dashboard

1. **Ve a tu servicio de backend** (`tienda-online-backend`)
2. **Environment** → **Editar variables**
3. **Actualiza `N8N_WEBHOOK_URL`:**
   ```
   https://n8n-automation-xxxx.onrender.com/webhook/order-created
   ```
4. **Save Changes**
5. **Render reiniciará el backend automáticamente**

---

## 🧪 Paso 7: Probar

### 7.1. Hacer un Pedido de Prueba

1. **Ve a tu tienda** (frontend en Render)
2. **Haz un pedido completo**
3. **Usa tu número de WhatsApp real**

### 7.2. Verificar en n8n

1. **En n8n → "Executions"**
2. **Deberías ver una nueva ejecución**
3. **Si hay error, click y revisa**

### 7.3. Verificar WhatsApp

**¡Deberías recibir el mensaje!** 📱

---

## ⚠️ Troubleshooting

### Problema: "Service Unavailable" al acceder a n8n

**Solución:**

- Espera 2-3 minutos (el servicio gratuito puede tardar en iniciar)
- Verifica los logs en Render Dashboard
- Asegúrate que el health check esté en `/healthz`

### Problema: El webhook no llega a n8n

**Solución:**

- Verifica que `N8N_WEBHOOK_URL` en el backend tenga la URL correcta
- Asegúrate que termine en `/webhook/order-created` (SIN `-test`)
- Verifica que el workflow esté ACTIVO en n8n

### Problema: No recibo el WhatsApp

**Solución:**

- Verifica las credenciales de Twilio en n8n
- Asegúrate de haber hecho "join [código]" en tu WhatsApp
- Revisa los logs de ejecución en n8n → Executions

---

## 💰 Costos

### Plan Free de Render:

- ✅ **n8n:** Gratis (con limitaciones)
- ⚠️ **Limitación:** Se duerme después de 15 minutos sin uso
- ⚠️ **Despertador:** Tarda 30-60 segundos en arrancar

### Plan Starter ($7/mes):

- ✅ Siempre activo (sin sleep)
- ✅ Respuesta inmediata
- ✅ Mejor para producción

**Recomendación:** Empieza con Free, luego upgrade a Starter cuando tengas tráfico real.

---

## 🎯 URLs Importantes

Después del deploy tendrás:

| Servicio     | URL                                                              |
| ------------ | ---------------------------------------------------------------- |
| **n8n**      | `https://n8n-automation-xxxx.onrender.com`                       |
| **Webhook**  | `https://n8n-automation-xxxx.onrender.com/webhook/order-created` |
| **Backend**  | `https://tienda-online-backend-xxxx.onrender.com`                |
| **Frontend** | `https://mi-tienda-online-xxxx.onrender.com`                     |

---

## ✅ Checklist Final

- [ ] Servicio n8n creado en Render
- [ ] Disco agregado para persistencia
- [ ] Variables de entorno configuradas
- [ ] Servicio en estado "Live"
- [ ] Cuenta de admin creada en n8n
- [ ] Workflow importado
- [ ] Credenciales de Twilio configuradas
- [ ] Workflow activado
- [ ] Variable `N8N_WEBHOOK_URL` actualizada en el backend
- [ ] Pedido de prueba realizado
- [ ] WhatsApp recibido ✅

---

## 🔄 Actualizar el Workflow

Cuando necesites actualizar el workflow:

1. **Exporta desde n8n local:**

   - Workflow → Export → Save JSON

2. **Importa en n8n producción:**
   - Workflow → Import from File

O simplemente **edita directamente en n8n producción** - los cambios se guardan automáticamente gracias al disco persistente.

---

## 📞 Soporte

Si algo no funciona:

1. Revisa los logs en Render Dashboard
2. Verifica las ejecuciones en n8n → Executions
3. Confirma que las credenciales de Twilio sean correctas
4. Asegúrate que tu número esté en el Sandbox de Twilio

---

¡Con esto tendrás n8n funcionando en producción en Render! 🚀📱
