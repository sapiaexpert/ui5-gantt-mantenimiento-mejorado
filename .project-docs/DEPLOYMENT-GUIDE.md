# Guía de Deployment - UI5 Gantt Mejorado

## 🎯 Objetivo

Desplegar la aplicación UI5 Gantt en SAP BTP Cloud Foundry.

## 📋 Pre-requisitos

### 1. Herramientas Instaladas
- [x] Node.js 18+ o 20+
- [x] Cloud Foundry CLI (`cf`)
- [x] MBT Build Tool (`mbt`)
- [x] Git

### 2. Verificar Instalación
```bash
node --version
npm --version
cf --version
mbt --version
git --version
```

### 3. Login a Cloud Foundry
```bash
cf login -a https://api.cf.eu10-004.hana.ondemand.com
# Usuario: tu email
# Org: IQUANT_SRL_iquantpayasyougo
# Space: iqt
```

## 🚀 Proceso de Deployment

### PASO 1: Preparar Proyecto

```bash
# Navegar al proyecto
cd D:\2024\GEMINI\MisterSAPPM\UI5Projects\ui5-gantt-mantenimiento-mejorado

# Instalar dependencias
npm install

# Instalar deployer
cd deployer
npm install
cd ..

# Instalar approuter
cd ..\gantt-approuter-mejorado
npm install
cd ..\ui5-gantt-mantenimiento-mejorado
```

### PASO 2: Build MTA

```bash
# Limpiar builds anteriores (opcional)
rmdir /s /q mta_archives
rmdir /s /q .mta

# Build MTA
mbt build

# Verificar que se creó el .mtar
dir mta_archives
```

**Salida esperada:**
```
ui5-gantt-mantenimiento-mejorado_1.0.0.mtar
```

### PASO 3: Deploy a BTP

```bash
# Deploy (REEMPLAZA versión existente)
cf deploy mta_archives/ui5-gantt-mantenimiento-mejorado_1.0.0.mtar

# Esperar... puede tomar 5-10 minutos
```

**Proceso de deployment:**
1. ✅ Crear/actualizar servicios (xsuaa, destination, html5-repo)
2. ✅ Subir módulo UI5
3. ✅ Ejecutar deployer (sube a html5-apps-repo)
4. ✅ Finalizar

### PASO 4: Verificar Deployment

```bash
# Ver aplicaciones
cf apps

# Verificar HTML5 apps
cf html5-list -di ui5-gantt-mantenimiento-mejorado-destination -u

# Ver servicios
cf services
```

**Verificación esperada:**

**cf apps:**
```
name                                           state     instances
gantt-approuter-mejorado                      started   1/1
ui5-gantt-mantenimiento-mejorado-deployer     stopped   0/1 (normal)
```

**cf html5-list:**
```
name: ui5ganttmantenimientomejorado
version: 1.0.0
```

**cf services:**
```
- ui5-gantt-mantenimiento-mejorado-xsuaa
- ui5-gantt-mantenimiento-mejorado-destination
- ui5-gantt-mantenimiento-mejorado-html5-repo-host
- ui5-gantt-mantenimiento-mejorado-html5-repo-runtime
- gantt-connectivity (existing)
```

### PASO 5: Acceder a la Aplicación

**URL:**
```
https://gantt-approuter-mejorado.cfapps.eu10-004.hana.ondemand.com
```

1. Abrir en navegador
2. Login con credenciales BTP
3. Verificar que carga el Gantt Chart
4. Probar filtros de fecha

## 🔄 Actualizar Aplicación Existente

### NO Crear Versiones (v2, v3, etc.)

El comando `cf deploy` **REEMPLAZA** la versión existente, NO crea una nueva.

```bash
# 1. Hacer cambios en código
# 2. Build
mbt build

# 3. Deploy (automáticamente reemplaza)
cf deploy mta_archives/*.mtar

# 4. Verificar
cf apps
```

### Workflow Completo de Actualización

```bash
# 1. Pull cambios (si trabajas en equipo)
git pull origin main

# 2. Hacer tus cambios
# ... editar código ...

# 3. Build y deploy
mbt build
cf deploy mta_archives/*.mtar

# 4. Git push
git add .
git commit -m "feat: descripción del cambio"
git push origin main

# 5. Verificar en producción
# Abrir https://gantt-approuter-mejorado.cfapps.eu10-004.hana.ondemand.com
```

## 🐛 Troubleshooting

### Error: "Module deployer not found"

**Causa:** Falta módulo deployer en mta.yaml

**Solución:**
```yaml
# Verificar que mta.yaml tiene:
modules:
  - name: ui5-gantt-mantenimiento-mejorado-deployer
    type: com.sap.application.content
    path: deployer
    # ...
```

### Error: "Could not find service"

**Causa:** Servicios no existen

**Solución:**
```bash
# Crear servicios manualmente
cf create-service xsuaa application ui5-gantt-mantenimiento-mejorado-xsuaa -c xs-security.json
cf create-service destination lite ui5-gantt-mantenimiento-mejorado-destination
cf create-service html5-apps-repo app-host ui5-gantt-mantenimiento-mejorado-html5-repo-host
cf create-service html5-apps-repo app-runtime ui5-gantt-mantenimiento-mejorado-html5-repo-runtime
```

### Error: "App not found in html5-list"

**Causa:** Deployer no ejecutó correctamente

**Solución:**
```bash
# 1. Verificar logs del deployer
cf logs ui5-gantt-mantenimiento-mejorado-deployer --recent

# 2. Re-deploy
cf deploy mta_archives/*.mtar -f
```

### Error 401 al acceder

**Causa:** No asignado role-collection

**Solución:**
1. Ir a BTP Cockpit
2. Security → Role Collections
3. Buscar "GanttViewerMejorado"
4. Asignar a tu usuario

### App muestra "503 Service Unavailable"

**Verificar:**
```bash
# 1. Approuter está corriendo
cf apps
# gantt-approuter-mejorado debe estar "started"

# 2. Restart si es necesario
cf restart gantt-approuter-mejorado

# 3. Ver logs
cf logs gantt-approuter-mejorado --recent
```

### Error de OData

**Verificar:**
1. Destination "IQT_800" existe en BTP
2. Cloud Connector está activo
3. Sistema on-premise está accesible

```bash
# Test destination
cf env gantt-approuter-mejorado
# Debe mostrar VCAP_SERVICES con destinations
```

## 📊 Monitoreo

### Ver Logs en Tiempo Real

```bash
# Logs del approuter
cf logs gantt-approuter-mejorado

# Logs del deployer
cf logs ui5-gantt-mantenimiento-mejorado-deployer --recent
```

### Métricas de Aplicación

```bash
# CPU y memoria
cf app gantt-approuter-mejorado

# Eventos
cf events gantt-approuter-mejorado
```

## 🔒 Seguridad

### Asignar Role-Collections

1. **BTP Cockpit** → Security → Role Collections
2. Crear/Buscar "GanttViewerMejorado"
3. Asignar a usuarios:
   - Add User
   - Ingresar email
   - Save

### Actualizar xs-security.json

Si cambias roles:

```bash
# 1. Editar xs-security.json
# 2. Update service
cf update-service ui5-gantt-mantenimiento-mejorado-xsuaa -c xs-security.json

# 3. Re-deploy
cf deploy mta_archives/*.mtar
```

## 📝 Checklist Final

Antes de considerar deployment exitoso:

- [ ] `cf apps` muestra gantt-approuter-mejorado como "started"
- [ ] `cf html5-list` muestra ui5ganttmantenimientomejorado
- [ ] URL responde (no 404, no 503)
- [ ] Login funciona
- [ ] Gantt Chart carga datos
- [ ] Filtros funcionan
- [ ] Tabla muestra información
- [ ] No hay errores en consola (F12)

## 🎉 Deployment Exitoso

Si todos los pasos anteriores funcionan, ¡deployment exitoso!

**Próximos pasos:**
1. Compartir URL con usuarios
2. Asignar role-collections
3. Monitorear logs
4. Recopilar feedback

---

**Notas importantes:**
- ⚠️ NO crear versiones manuales (v2, v3)
- ⚠️ `cf deploy` REEMPLAZA, no crea nuevo
- ⚠️ Approuter debe estar en carpeta SEPARADA
- ⚠️ Módulo deployer es OBLIGATORIO
