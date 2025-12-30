# 🚀 Guía Paso a Paso: Configurar WhatsApp con n8n + Twilio

## ✅ Prerequisitos Completados

- ✅ n8n corriendo en http://localhost:5680
- ✅ Cuenta de Twilio creada
- ✅ Backend configurado

---

## 📱 Paso 1: Configurar Twilio WhatsApp Sandbox

### 1.1. Accede a Twilio Console

Ve a: https://console.twilio.com/

### 1.2. Activa WhatsApp Sandbox

1. Menú lateral → **Messaging** → **Try it out** → **Send a WhatsApp message**
2. O directo: https://console.twilio.com/us1/develop/sms/try-it-out/whatsapp-learn

### 1.3. Une tu WhatsApp al Sandbox

Verás instrucciones como:

```
Join your sandbox by sending:
join [código-único]

To: +1 415 523-8886
```

**Acción:**

1. Abre WhatsApp en tu celular
2. Envía ese mensaje al número indicado
3. Recibirás confirmación: "You are all set!"

### 1.4. Obtén tus Credenciales

En https://console.twilio.com/ verás:

```
Account SID: ACxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
Auth Token: [Click para revelar] xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

**Copia estos datos, los necesitarás más adelante.**

---

## 🔑 Paso 2: Configurar Variables de Entorno

### 2.1. Edita el archivo `.env` del backend

Ubicación: `tienda-online-backend/.env`

**Agrega estas líneas:**

```env
# n8n Configuration
N8N_WEBHOOK_URL=http://localhost:5680/webhook/order-created
N8N_WEBHOOK_SECRET=mi-secreto-super-seguro-123
BACKEND_URL=http://localhost:4000/api
FRONTEND_URL=http://localhost:3000

# Twilio Configuration
TWILIO_ACCOUNT_SID=ACxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
TWILIO_AUTH_TOKEN=xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
TWILIO_WHATSAPP_FROM=whatsapp:+14155238886
```

**Reemplaza:**

- `ACxxxx...` → Tu Account SID de Twilio
- `xxxxx...` → Tu Auth Token de Twilio
- `+14155238886` → El número del sandbox que te dio Twilio

### 2.2. Reinicia el backend

```bash
# Si usas npm run start:dev, solo guarda el archivo y se reiniciará automáticamente
# Si no, detén (Ctrl+C) y vuelve a ejecutar:
npm run start:dev
```

---

## 🔄 Paso 3: Importar Workflow en n8n

### 3.1. Accede a n8n

Abre en tu navegador: http://localhost:5680

### 3.2. Crea tu cuenta (Primera vez)

Si es la primera vez, te pedirá crear un usuario administrador.

### 3.3. Importar el Workflow

1. **Click en el menú** (☰ arriba a la izquierda)
2. **Import from File**
3. **Selecciona el archivo**: `n8n_dev/workflow-whatsapp-order-notifications.json`
4. **Click "Import"**

### 3.4. Configurar Credenciales de Twilio

Verás un nodo rojo que dice **"Send WhatsApp via Twilio"**.

1. **Click en el nodo rojo**
2. **Click en "Create New Credentials"**
3. **Ingresa:**
   - **Credential Name**: `Twilio account`
   - **Account SID**: Tu Account SID
   - **Auth Token**: Tu Auth Token
4. **Click "Save"**

### 3.5. Activar el Workflow

1. **Click en el switch "Inactive"** (arriba a la derecha)
2. Cambiará a **"Active"** ✅
3. ¡El workflow ya está escuchando en `http://localhost:5680/webhook/order-created`!

---

## 🧪 Paso 4: Probar el Flujo Completo

### Opción A: Prueba Manual (Recomendada para empezar)

#### 4.1. Probar el endpoint manualmente

Abre una terminal y ejecuta:

```bash
curl -X POST http://localhost:4000/api/webhooks/order-created ^
  -H "Content-Type: application/json" ^
  -d "{\"orderId\": \"ID-DE-UN-PEDIDO-EXISTENTE\"}"
```

**Reemplaza** `ID-DE-UN-PEDIDO-EXISTENTE` con un ID real de un pedido en tu BD.

#### 4.2. Verifica en n8n

1. Ve a n8n → **Executions** (menú lateral)
2. Verás la ejecución del workflow
3. Si hay error, podrás ver dónde falló

#### 4.3. Verifica tu WhatsApp

Deberías recibir un mensaje de WhatsApp con los detalles del pedido!

---

### Opción B: Prueba Real (Flujo Completo)

#### 4.1. Ve a tu tienda como cliente

`http://localhost:3000/[slug-de-tu-tienda]`

#### 4.2. Agrega productos al carrito

#### 4.3. Completa el checkout

- Ingresa tus datos (usa tu número de WhatsApp real)
- Completa el formulario
- Envía el pedido

#### 4.4. Verifica los logs

**En la terminal del backend verás:**

```
✅ n8n webhook triggered for order abc123-def456
```

**En n8n verás:**

- Nueva ejecución en "Executions"
- Estado: Success ✅

#### 4.5. Verifica tu WhatsApp

¡Deberías recibir el mensaje automáticamente! 🎉

---

## 🔍 Troubleshooting

### Problema: No recibo el WhatsApp

**Solución 1: Verifica que tu número esté en el Sandbox**

- Ve a la consola de Twilio
- Sección "WhatsApp Sandbox"
- Verifica que tu número aparezca en "Sandbox Participants"

**Solución 2: Verifica el formato del número**
El código JavaScript en n8n formatea el número automáticamente, pero si no funciona:

- Argentina: `+549` + área (sin 0) + número
- Ejemplo: `+5493815551234`

**Solución 3: Revisa los logs de n8n**

1. Ve a n8n → Executions
2. Click en la ejecución fallida
3. Verás el error específico

### Problema: Error en las credenciales de Twilio

**Verifica:**

- Account SID empieza con `AC`
- Auth Token es el correcto (no confundir con API Key)
- El número del sandbox incluye `whatsapp:` al inicio

### Problema: El webhook no se dispara

**Verifica:**

1. Backend corriendo: http://localhost:4000/api
2. n8n corriendo: http://localhost:5680
3. Workflow activado (switch verde)
4. Variables de entorno correctas en `.env`

---

## 📊 Verificar que Todo Funciona

### ✅ Checklist Final

- [ ] Twilio Sandbox activado
- [ ] Tu WhatsApp unido al Sandbox
- [ ] Variables en `.env` configuradas
- [ ] Backend reiniciado
- [ ] n8n workflow importado
- [ ] Credenciales de Twilio configuradas en n8n
- [ ] Workflow activado
- [ ] Prueba manual exitosa
- [ ] Mensaje de WhatsApp recibido

---

## 🎉 ¡Listo!

Si todos los pasos anteriores funcionaron, ahora cada vez que un cliente haga un pedido:

1. ✅ Se crea el pedido en la BD
2. ✅ Backend dispara el webhook a n8n
3. ✅ n8n genera el mensaje personalizado
4. ✅ Twilio envía el WhatsApp al cliente
5. ✅ Cliente recibe confirmación automática

**Sin que el cliente tenga que salir de la aplicación!**

---

## 📞 Próximos Pasos (Opcional)

### Migrar a Producción

1. **Twilio:** Comprar número verificado de WhatsApp Business (~$1/mes)
2. **n8n:** Hospedar en Render/Railway/DigitalOcean
3. **Webhook URL:** Actualizar a `https://tu-n8n.com/webhook/order-created`

### Personalizar más el mensaje

Puedes editar el nodo "Prepare WhatsApp Message" en n8n para:

- Agregar emojis personalizados
- Incluir instrucciones de pago específicas
- Agregar promociones
- Etc.

---

## 🆘 ¿Necesitas Ayuda?

Si algo no funciona:

1. Revisa los logs del backend
2. Revisa las ejecuciones en n8n
3. Verifica las credenciales de Twilio
4. Asegúrate que tu número esté en el Sandbox

---

**¡Éxito con tu sistema de notificaciones automáticas por WhatsApp!** 🚀📱
