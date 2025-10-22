# Arquitectura Técnica - UI5 Gantt Mantenimiento Mejorado

## 🏗️ Visión General

Esta aplicación sigue el patrón MVC (Model-View-Controller) de SAPUI5 con TypeScript, desplegada como MTA en SAP BTP Cloud Foundry.

## 📐 Diagrama de Arquitectura

```
┌─────────────────────────────────────────────────────────────┐
│                        SAP BTP                              │
│  ┌───────────────────────────────────────────────────────┐  │
│  │              Cloud Foundry Runtime                    │  │
│  │  ┌─────────────────┐      ┌─────────────────┐        │  │
│  │  │   HTML5 Repo    │      │    XSUAA        │        │  │
│  │  │   (app-host)    │      │  (Security)     │        │  │
│  │  └─────────────────┘      └─────────────────┘        │  │
│  │                                                        │  │
│  │  ┌─────────────────┐      ┌─────────────────┐        │  │
│  │  │   Destination   │◄────►│  Connectivity   │        │  │
│  │  │   (IQT_800)     │      │   Service       │        │  │
│  │  └─────────────────┘      └─────────────────┘        │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                            │
                            │ Cloud Connector
                            ▼
┌─────────────────────────────────────────────────────────────┐
│                    SAP On-Premise                           │
│  ┌───────────────────────────────────────────────────────┐  │
│  │              SAP ERP System                           │  │
│  │  ┌─────────────────────────────────────────────────┐  │  │
│  │  │       API_MAINTENANCEORDER (OData V2)          │  │  │
│  │  │  - MaintenanceOrder                            │  │  │
│  │  │  - Equipment, Plant, Priority                  │  │  │
│  │  │  - Dates, Descriptions, Responsible            │  │  │
│  │  └─────────────────────────────────────────────────┘  │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

## 🔄 Flujo de Datos

### 1. Carga Inicial de Datos
```
Usuario → UI5 App → OData Model → Destination IQT_800 
   → Cloud Connector → SAP ERP → API_MAINTENANCEORDER
   → Response (200 orders) → Process in Client → Render Gantt
```

### 2. Filtrado por Fechas
```
Usuario selecciona fechas → DatePicker onChange 
   → Controller.onFilterByDate() → Filter in JavaScript (CLIENT-SIDE)
   → Update dataModel → Re-render Gantt & Table
```

### 3. Actualización de Datos
```
Usuario click Refresh → Controller.onRefresh()
   → New OData.read() → Process → Update UI
```

## 🧩 Componentes Principales

### Component.ts
**Propósito**: Bootstrap de la aplicación UI5
```typescript
- Inicializa router
- Crea modelos (device, appModel)
- Configura content density
```

### BaseController.ts
**Propósito**: Controlador base con métodos comunes
```typescript
- getRouter(): Router navigation
- getModel(): Model access
- setModel(): Model management
- getResourceBundle(): i18n access
- navTo(): Navigation helper
- onNavBack(): Back navigation
```

### Main.controller.ts
**Propósito**: Lógica principal de la aplicación
```typescript
Métodos clave:
- _loadMaintenanceOrders(): Carga OData (con $top=200)
- _processOrders(): Procesa y ordena datos
- onFilterByDate(): Filtrado EN CLIENTE
- onClearFilters(): Limpia filtros
- onRefresh(): Recarga datos
```

### Main.view.xml
**Propósito**: UI principal con Gantt y tabla
```xml
Secciones:
- Cards de estadísticas
- Panel de filtros (DatePickers)
- GanttChartWithTable
- Tabla detallada responsive
```

## 📊 Modelos de Datos

### 1. OData Model (unnamed "")
**Tipo**: sap.ui.model.odata.v2.ODataModel
**Fuente**: API_MAINTENANCEORDER
**Configuración**:
```json
{
  "useBatch": false,
  "defaultBindingMode": "TwoWay"
}
```

### 2. dataModel (JSONModel)
**Propósito**: Datos procesados para UI
```javascript
{
  orders: [],        // Órdenes originales de OData
  ganttData: [],     // Datos transformados para Gantt
  statistics: {
    totalOrders: 0,
    lastUpdate: ""
  }
}
```

**Estructura ganttData**:
```javascript
{
  id: "4500001234",
  orderId: "4500001234",
  description: "Mantenimiento preventivo bomba",
  priority: "1",
  priorityState: "Error",  // Error|Warning|None
  startDate: Date,
  endDate: Date,
  duration: 7,
  equipment: "10001234",
  equipmentName: "Bomba centrífuga B-101",
  responsible: "JPEREZ",
  plant: "1000",
  orderType: "PM01",
  color: "#BB0000",  // Rojo|Naranja|Azul
  StartDate: "2024-10-01T00:00:00Z",
  EndDate: "2024-10-08T00:00:00Z"
}
```

### 3. appModel (JSONModel)
**Propósito**: Estado de la aplicación
```javascript
{
  busy: false,        // Loading state
  totalOrders: 0,     // Total count
  lastUpdate: "",     // Timestamp
  dateFrom: null,     // Filter start date
  dateTo: null        // Filter end date
}
```

### 4. device (JSONModel)
**Propósito**: Información del dispositivo
**Fuente**: sap.ui.Device
**Modo**: OneWay (read-only)

## 🎨 Lógica de Colores

```typescript
// Prioridad 1 = CRÍTICO
if (priority === "1") {
  color = "#BB0000";      // Rojo
  state = "Error";
}

// Prioridad 2 = ALTO
else if (priority === "2") {
  color = "#FF8800";      // Naranja
  state = "Warning";
}

// Otras prioridades = NORMAL
else {
  color = "#0070F2";      // Azul
  state = "None";
}
```

## 🔐 Seguridad (XSUAA)

### Configuración xs-security.json
```json
{
  "scopes": ["$XSAPPNAME.Display"],
  "role-templates": ["Viewer"],
  "role-collections": ["GanttViewerMejorado"]
}
```

### Flujo de Autenticación
```
1. Usuario accede a URL
2. Approuter (futuro) intercepta
3. Redirect a XSUAA login
4. Usuario autenticado → JWT token
5. Token validado → Acceso a app
```

## 📦 MTA Build Process

### Módulos en mta.yaml

#### 1. deployer (OBLIGATORIO)
```yaml
- name: ui5-gantt-mantenimiento-mejorado-deployer
  type: com.sap.application.content
  path: deployer
  requires:
    - ui5-gantt-mantenimiento-mejorado-html5-repo-host
```
**Función**: Sube la app al HTML5 Repository

#### 2. UI Module
```yaml
- name: ui5-gantt-mantenimiento-mejorado-ui
  type: html5
  path: .
  build-parameters:
    commands:
      - npm ci
      - npm run build
```
**Función**: Build de la aplicación UI5

### Recursos (Services)
```yaml
resources:
  - html5-repo-host      # Almacenamiento de app
  - html5-repo-runtime   # Runtime para servir app
  - xsuaa                # Autenticación
  - destination          # Conexión a SAP
  - connectivity         # Cloud Connector
```

## 🔄 Ciclo de Vida MTA

```
1. Development
   ├── npm run serve (local testing)
   └── TypeScript → JavaScript transpilation

2. Build
   ├── mbt build
   ├── Transpile TypeScript
   ├── Bundle UI5 resources
   └── Create .mtar archive

3. Deploy
   ├── cf deploy *.mtar
   ├── Create/update services
   ├── Upload to html5-repo
   └── Start applications

4. Runtime
   ├── User requests app
   ├── HTML5 repo serves static files
   ├── OData calls → Destination
   └── Data rendering in UI
```

## ⚡ Optimizaciones Aplicadas

### 1. Client-Side Filtering
**Por qué**: Evitar problemas con OData V2 y $orderby
```typescript
// ❌ MAL (puede fallar)
oModel.read("/MaintenanceOrder", {
  urlParameters: {
    $orderby: "MaintOrdBasicStartDate"
  }
});

// ✅ BIEN
oModel.read("/MaintenanceOrder", {
  urlParameters: { $top: "200" }
});
// Luego ordenar en JavaScript
aOrders.sort((a, b) => new Date(a.date) - new Date(b.date));
```

### 2. Lazy Loading en Tabla
```xml
<Table
  growing="true"
  growingThreshold="50"
  growingScrollToLoad="true">
```
**Beneficio**: Mejora performance con muchas órdenes

### 3. Transpilación TypeScript Asíncrona
```yaml
# ui5.yaml
builder:
  customTasks:
    - name: ui5-task-transpile
      configuration:
        transpileAsync: true
```
**Beneficio**: Build más rápido

## 🧪 Testing (Futuro)

### Unit Tests (QUnit)
```typescript
// test/unit/controller/Main.controller.test.ts
QUnit.test("Should load orders", function(assert) {
  // Test _loadMaintenanceOrders()
});
```

### Integration Tests (OPA5)
```typescript
// test/integration/NavigationJourney.js
opaTest("Should see gantt chart", function(Given, When, Then) {
  // Test user journey
});
```

## 📈 Escalabilidad

### Manejo de Grandes Volúmenes
```typescript
// Actual: 200 órdenes
$top: "200"

// Si se necesitan más:
1. Implementar paginación
2. Usar $skip para cargar más
3. Considerar filtrado server-side cuando metadata lo permita
```

### Caching
```typescript
// Futuro: Implementar cache local
const cachedData = localStorage.getItem('maintenanceOrders');
if (cachedData && !isExpired(cachedData)) {
  useCachedData();
} else {
  loadFromOData();
}
```

## 🔍 Debugging

### Console Logs Implementados
```typescript
console.log("✅ Cargadas N órdenes");
console.log("📊 Órdenes con fechas válidas: N");
console.log("🎨 Datos Gantt preparados: N items");
console.log("🔍 Filtrando por rango: ...");
console.log("❌ OData Error:", error);
```

### Chrome DevTools
1. **Network Tab**: Ver llamadas OData
2. **Console**: Ver logs de aplicación
3. **Application > Local Storage**: Ver modelos JSON

## 🚀 Performance Metrics

### Objetivos
- **First Load**: < 3 segundos
- **OData Response**: < 2 segundos
- **Gantt Render**: < 1 segundo
- **Filter Response**: < 500ms (client-side)

---

**Nota**: Esta arquitectura está diseñada para ser mantenible, escalable y seguir las mejores prácticas de SAPUI5 y BTP.
