# Troubleshooting - UI5 Gantt Mantenimiento Mejorado

## 🚨 Problemas Comunes y Soluciones

### 📦 BUILD ISSUES

#### Error: "Cannot find module '@sapui5/ts-types-esm'"
```bash
# Causa: Dependencias no instaladas
# Solución:
npm install
cd deployer && npm install && cd ..
```

#### Error: "TypeScript compilation failed"
```bash
# Verificar errores de TypeScript
npm run ts-typecheck

# Si hay errores:
# 1. Revisar controller files
# 2. Verificar tipos importados
# 3. Revisar tsconfig.json

# Fix común: Regenerar node_modules
rm -rf node_modules package-lock.json
npm install
```

#### Error: "ui5 build failed"
```bash
# Causa: ui5.yaml mal configurado
# Verificar:
cat ui5.yaml

# Reinstalar UI5 CLI
npm install -g @ui5/cli@latest
npm run build
```

#### Error: "mbt build failed - module not found"
```bash
# Causa: Falta módulo deployer
# Verificar estructura:
ls -la deployer/

# Debe contener:
# - package.json
# - manifest.yaml

# Si falta algo, recrear:
mkdir -p deployer
# Copiar archivos de docs/
```

---

### 🚀 DEPLOYMENT ISSUES

#### Error: "App not in html5-list"
**Síntoma**: `cf html5-list` no muestra la app

**Causa**: Falta módulo deployer en mta.yaml

**Solución**:
```bash
# 1. Verificar mta.yaml
cat mta.yaml | grep deployer

# Debe incluir:
modules:
  - name: ui5-gantt-mantenimiento-mejorado-deployer
    type: com.sap.application.content
    path: deployer

# 2. Si falta, agregar y re-deploy
vim mta.yaml  # Agregar módulo deployer
mbt build
cf deploy mta_archives/*.mtar
```

#### Error: "Service instance already exists"
```bash
# Durante deployment
# Error: Creating service ... Service already exists

# Solución 1: Usar service existente
# Verificar en mta.yaml si el nombre coincide

# Solución 2: Eliminar y recrear
cf delete-service SERVICE_NAME -f
cf deploy mta_archives/*.mtar
```

#### Error: "Not enough memory quota"
```bash
# Error: Insufficient resources available

# Solución 1: Liberar memoria
cf delete-orphaned-routes
cf delete OLD_APPS -f

# Solución 2: Ver cuota actual
cf quota

# Solución 3: Reducir memoria en manifest.yaml
# deployer/manifest.yaml:
memory: 128M  # (en vez de 256M)
```

#### Error: "Deployer app crashed"
```bash
# Ver logs
cf logs ui5-gantt-mantenimiento-mejorado-deployer --recent

# Causas comunes:
# 1. Falta @sap/html5-app-deployer
cd deployer
npm install @sap/html5-app-deployer
cd ..
mbt build && cf deploy mta_archives/*.mtar

# 2. Permisos incorrectos
# Verificar bindings en BTP Cockpit
```

---

### 🌐 ODATA / CONNECTIVITY ISSUES

#### Error: "Failed to load metadata"
**Síntoma**: Console muestra error OData, no carga datos

**Diagnóstico**:
```javascript
// 1. Abrir Console (F12) → Network tab
// 2. Buscar llamada a: /sap/opu/odata/sap/API_MAINTENANCEORDER/$metadata
// 3. Ver código de error
```

**Solución por código de error**:

##### 401 Unauthorized
```bash
# Causa: Credenciales incorrectas
# Verificar Destination IQT_800 en BTP Cockpit
# → Connectivity → Destinations → IQT_800
# → User/Password correctos
# → sap-client correcto (800)
```

##### 404 Not Found
```bash
# Causa: URL incorrecta o servicio no existe
# Verificar en SAP:
# Transaction: /IWFND/MAINT_SERVICE
# Buscar: API_MAINTENANCEORDER
# Estado: Activado

# Verificar URL en Destination:
URL: http://your-system:8000/sap/opu/odata/sap/API_MAINTENANCEORDER;v=2/
```

##### 500 Internal Server Error
```bash
# Causa: Error en SAP backend
# Ver logs en SAP:
# Transaction: SLG1
# Object: /IWFND/

# Posibles causas:
# 1. Service no activado
# 2. Permisos faltantes para usuario
# 3. Error en implementación BAPI
```

##### 503 Service Unavailable
```bash
# Causa 1: Cloud Connector inactivo
# Solución: Iniciar Cloud Connector

# Causa 2: Access mapping incorrecto
# Verificar en Cloud Connector UI:
# → Resources
# → Path: /sap/opu/odata

# Causa 3: Sistema SAP apagado
# Verificar conectividad: ping <sap-host>
```

#### Error: "CORS policy blocked"
```bash
# Error en console: Access-Control-Allow-Origin

# ⚠️ NO debería ocurrir con Destination
# Destination maneja CORS automáticamente

# Si ocurre:
# 1. Verificar que requests van a través de Destination
# 2. Verificar manifest.json:
"uri": "/sap/opu/odata/sap/API_MAINTENANCEORDER;v=2/"
# NO: "uri": "http://direct-sap-url..."

# 3. Verificar xs-app.json (si usas Approuter):
{
  "source": "^/sap/opu/(.*)$",
  "destination": "IQT_800"
}
```

#### Error: "400 Bad Request - Invalid orderby field"
```bash
# Error: The 'MaintOrdBasicStartDate' is not a property of 'MaintenanceOrder'

# Causa: Usar $orderby con campo que no existe en metadata

# ✅ SOLUCIÓN IMPLEMENTADA:
# NO usamos $orderby en servidor
# Ordenamos en cliente (JavaScript)

// Ver Main.controller.ts línea ~50
oModel.read("/MaintenanceOrder", {
  urlParameters: {
    $top: "200"  // SIN $orderby
  }
});

// Ordenar después en cliente línea ~80
aOrders.sort((a, b) => 
  new Date(a.MaintOrdBasicStartDate) - new Date(b.MaintOrdBasicStartDate)
);
```

---

### 🎨 UI / DISPLAY ISSUES

#### Gantt Chart no muestra barras
**Síntoma**: Gantt se carga pero sin barras visuales

**Diagnóstico**:
```javascript
// Console (F12):
console.log("Gantt data:", this._oDataModel.getProperty("/ganttData"));

// Verificar que cada item tenga:
// - StartDate (ISO string)
// - EndDate (ISO string)
// - id
// - color
```

**Solución**:
```typescript
// Verificar en Main.controller.ts método _processOrders()
// Línea ~95

// Fechas deben ser válidas:
const startDate = new Date(order.MaintOrdBasicStartDate);
if (isNaN(startDate.getTime())) {
  console.error("Invalid start date:", order.MaintOrdBasicStartDate);
  return; // Skip esta orden
}
```

#### Tabla vacía pero Gantt con datos
**Causa**: Binding incorrecto en tabla

**Solución**:
```xml
<!-- Main.view.xml -->
<!-- Verificar binding path -->
<Table items="{dataModel>/ganttData}">  <!-- Correcto -->
<!-- NO: items="{/ganttData}" -->
```

#### Filtros no funcionan
**Síntoma**: DatePicker selecciona fechas pero no filtra

**Diagnóstico**:
```typescript
// Console:
const dateFrom = this.byId("dateFrom");
console.log("DateFrom control:", dateFrom);
console.log("DateFrom value:", dateFrom?.getDateValue());
```

**Solución**:
```typescript
// Verificar IDs en Main.controller.ts y Main.view.xml coinciden
// Controller:
const oDateFrom = this.byId("dateFrom") as any;

// View:
<DatePicker id="dateFrom" ... />
```

#### Colores incorrectos en Gantt
**Problema**: Todas las barras del mismo color

**Causa**: Lógica de color no aplicada

**Solución**:
```typescript
// Verificar en _processOrders() línea ~102
let color = "#0070F2";
if (order.MaintPriority === "1") {
  color = "#BB0000";  // Rojo
} else if (order.MaintPriority === "2") {
  color = "#FF8800";  // Naranja
}

// IMPORTANTE: Verificar que order.MaintPriority es string, no número
console.log(typeof order.MaintPriority);  // Debe ser "string"
```

---

### 🔐 SECURITY / ACCESS ISSUES

#### Error: "Forbidden - insufficient scopes"
```bash
# Error 403 al acceder a app

# Causa: Usuario no tiene rol asignado

# Solución:
# 1. BTP Cockpit → Security → Role Collections
# 2. Buscar: GanttViewerMejorado
# 3. Assign to Users → Agregar tu usuario
# 4. Logout y login nuevamente
```

#### Error: "XSUAA authentication failed"
```bash
# Causa: xs-security.json mal configurado

# Verificar:
cat xs-security.json

# Debe tener:
{
  "xsappname": "ui5-gantt-mantenimiento-mejorado",
  "tenant-mode": "dedicated",
  "scopes": [...],
  "role-templates": [...],
  "role-collections": [...]
}

# Si cambias xs-security.json:
cf update-service ui5-gantt-mantenimiento-mejorado-xsuaa -c xs-security.json
```

---

### 🗄️ DATA ISSUES

#### No aparecen órdenes
**Síntoma**: Gantt y tabla vacíos

**Diagnóstico paso a paso**:

1. **Verificar Network call**:
```javascript
// F12 → Network → Filter: "MaintenanceOrder"
// Ver request a: /sap/opu/odata/sap/API_MAINTENANCEORDER/MaintenanceOrder?$top=200
// Status code?
// Response body?
```

2. **Verificar Response**:
```javascript
// Si Status 200, ver response:
{
  "d": {
    "results": [...]  // Debe tener array
  }
}

// Si results vacío:
// → No hay datos en SAP
// → Filtros en backend
// → Permisos insuficientes
```

3. **Verificar Processing**:
```javascript
// Console logs:
// "✅ Cargadas N órdenes" → Request exitoso
// "📊 Órdenes con fechas válidas: M" → Filtrado exitoso
// Si M = 0 → Órdenes sin fechas válidas
```

#### Fechas incorrectas en Gantt
**Problema**: Barras en posiciones extrañas

**Causa**: Formato de fecha incorrecto

**Solución**:
```typescript
// Verificar formato OData:
// Debe ser: /Date(1234567890000)/
// O: 2024-10-01T00:00:00Z

// En _processOrders():
const startDate = new Date(order.MaintOrdBasicStartDate);
console.log("Parsed date:", startDate);
// Debe mostrar fecha válida, no "Invalid Date"
```

#### Duración incorrecta
**Problema**: Columna Duración muestra valores extraños

**Verificar cálculo**:
```typescript
// En _processOrders() línea ~97
const duration = Math.ceil(
  (endDate.getTime() - startDate.getTime()) / (1000 * 3600 * 24)
);

// Verificar:
console.log("Start:", startDate);
console.log("End:", endDate);
console.log("Duration:", duration, "days");
```

---

### 💻 LOCAL DEVELOPMENT ISSUES

#### npm run serve falla
```bash
# Error: Cannot find module 'ui5-task-transpile'

# Solución:
npm install
npm install -g @ui5/cli

# Limpiar cache
npm cache clean --force
rm -rf node_modules package-lock.json
npm install
```

#### TypeScript no compila
```bash
# Error: TS errors in controller

# Verificar tsconfig.json
cat tsconfig.json

# Reinstalar tipos
npm install --save-dev @sapui5/ts-types-esm@1.141.1

# Verificar imports en controllers:
import Controller from "sap/ui/core/mvc/Controller";  // Correcto
// NO: import { Controller } from "...";
```

#### Livereload no funciona
```bash
# Cambios no se reflejan automáticamente

# Verificar ui5.yaml:
server:
  customMiddleware:
    - name: ui5-middleware-livereload
      afterMiddleware: compression
      configuration:
        debug: true
        port: 35729

# Reinstalar:
npm install ui5-middleware-livereload --save-dev
```

---

### 🔍 DEBUGGING TOOLS

#### Habilitar más logs
```typescript
// En Component.ts, agregar:
public init(): void {
  // Debug mode
  if (window.location.hostname === "localhost") {
    console.log("🐛 Debug mode enabled");
    sap.ui.getCore().getConfiguration().setDebug(true);
  }
  
  super.init();
  // ...
}
```

#### Ver modelos en console
```javascript
// En Chrome Console:
// 1. Obtener core UI5
sap.ui.getCore()

// 2. Obtener componente
const comp = sap.ui.getCore().byId("container-ui5.gantt.mantenimiento.mejorado")

// 3. Ver modelos
const dataModel = comp.getModel("dataModel")
dataModel.getData()

// 4. Ver datos Gantt
dataModel.getProperty("/ganttData")
```

#### Network throttling
```javascript
// Chrome DevTools → Network → Throttling
// Probar: Slow 3G
// Verificar que loading indicators funcionan
```

---

### 📱 RESPONSIVE ISSUES

#### Layout roto en móvil
```xml
<!-- Verificar en Main.view.xml -->
<!-- Usar demandPopin para columnas -->
<Column demandPopin="true" minScreenWidth="Tablet">
  <Text text="Columna" />
</Column>
```

#### Gantt no responsive
```xml
<!-- Gantt Chart tiene height fijo -->
<gantt:GanttChartWithTable
  height="500px"  <!-- Puede ajustar según device -->
```

---

### 🆘 ÚLTIMA INSTANCIA

Si nada funciona:

```bash
# 1. Borrar todo y empezar de cero
cf undeploy ui5-gantt-mantenimiento-mejorado --delete-services

# 2. Limpiar local
rm -rf node_modules package-lock.json dist/ mta_archives/
rm -rf deployer/node_modules deployer/package-lock.json

# 3. Reinstalar
npm install
cd deployer && npm install && cd ..

# 4. Build y deploy limpio
mbt build
cf deploy mta_archives/*.mtar

# 5. Verificar paso a paso
cf apps
cf services
cf html5-list -di ui5-gantt-mantenimiento-mejorado-destination
```

---

### 📞 Contacto Soporte

Si el problema persiste:
1. ✅ Recopilar logs: `cf logs APP --recent > logs.txt`
2. ✅ Screenshot de error en console
3. ✅ Pasos para reproducir
4. ✅ Environment info (cf target, versions)
5. ✅ Contactar equipo de desarrollo

---

**Última actualización**: Octubre 2024  
**Versión del documento**: 1.0.0
