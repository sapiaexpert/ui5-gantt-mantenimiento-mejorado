# UI5 Gantt Mantenimiento Mejorado - README

## 📋 Descripción del Proyecto

Aplicación SAP UI5 con TypeScript que visualiza órdenes de mantenimiento usando Gantt Chart.

## 🎯 Características Principales

- **Gantt Chart Interactivo**: Timeline visual de órdenes con colores por prioridad
- **Filtros Inteligentes**: Rango de fechas procesado en cliente
- **Tabla Detallada**: Vista completa con todas las propiedades
- **Estadísticas**: Cards con total de órdenes y última actualización
- **Responsive**: Funciona en desktop, tablet y mobile

## 🏗️ Arquitectura

```
ui5-gantt-mantenimiento-mejorado/
├── webapp/                    # Código UI5
│   ├── controller/           # Controllers TypeScript
│   ├── view/                 # Views XML
│   ├── i18n/                 # Traducciones
│   ├── css/                  # Estilos custom
│   └── manifest.json         # App descriptor
├── deployer/                 # HTML5 Deployer (CRÍTICO)
├── mta.yaml                  # Multi-Target Application
├── xs-security.json          # XSUAA config
└── package.json

gantt-approuter-mejorado/     # Approuter separado
├── xs-app.json              # Routing rules
└── manifest.yml             # CF deployment
```

## 🔧 Tecnologías Utilizadas

- **SAPUI5**: 1.141.1
- **TypeScript**: 5.3+
- **sap.gantt**: Gantt Chart library
- **OData V2**: API_MAINTENANCEORDER
- **BTP**: Cloud Foundry
- **MTA**: Multi-Target Application

## 📊 Integración OData

### Servicio
- **API**: API_MAINTENANCEORDER (OData V2)
- **EntitySet**: MaintenanceOrder
- **Destino BTP**: IQT_800
- **Conexión**: SAP on-premise via Cloud Connector

### Campos Utilizados
```javascript
{
  MaintenanceOrder,           // ID único
  MaintenanceOrderType,       // Tipo de orden
  MaintenanceOrderDesc,       // Descripción
  MaintOrdBasicStartDate,     // Fecha inicio
  MaintOrdBasicEndDate,       // Fecha fin
  MaintPriority,              // Prioridad (1=Alta, 2=Media)
  Equipment,                  // ID Equipo
  EquipmentName,              // Nombre equipo
  MaintenancePlant,           // Planta
  MaintOrdPersonResponsible   // Responsable
}
```

## 🎨 Colores por Prioridad

- 🔴 **Rojo (#FF0000)**: Prioridad 1 (Alta)
- 🟠 **Naranja (#FF8800)**: Prioridad 2 (Media)
- 🔵 **Azul (#0070F2)**: Otras prioridades

## ⚙️ Configuración Importante

### ⚠️ Sin $orderby en OData
```typescript
// ❌ MAL - Puede causar error 400
$orderby: "MaintOrdBasicStartDate"

// ✅ BIEN - Ordenar en cliente
aOrders.sort((a, b) => {
  return new Date(a.MaintOrdBasicStartDate) - new Date(b.MaintOrdBasicStartDate);
});
```

### ⚠️ Filtros en Cliente
```typescript
// Filtrar fechas en JavaScript, NO en servidor
const aFiltered = orders.filter(order => {
  const orderDate = new Date(order.MaintOrdBasicStartDate);
  return orderDate >= dateFrom && orderDate <= dateTo;
});
```

## 📦 Instalación Local

```bash
# Navegar al proyecto
cd ui5-gantt-mantenimiento-mejorado

# Instalar dependencias UI5
npm install

# Instalar deployer
cd deployer
npm install
cd ..

# Instalar approuter
cd ../gantt-approuter-mejorado
npm install
```

## 🚀 Ejecución Local

```bash
cd ui5-gantt-mantenimiento-mejorado
npm run serve
```

Acceder en: http://localhost:8080

## 🌐 Deployment a BTP

### Build MTA
```bash
cd ui5-gantt-mantenimiento-mejorado
mbt build
```

### Deploy a Cloud Foundry
```bash
cf deploy mta_archives/*.mtar
```

### Verificar
```bash
cf apps
cf html5-list -di ui5-gantt-mantenimiento-mejorado-destination -u
```

### URL de Producción
```
https://gantt-approuter-mejorado.cfapps.eu10-004.hana.ondemand.com
```

## 🔄 Actualizar Aplicación

```bash
# Hacer cambios en código
# ...

# Build y redeploy (REEMPLAZA versión, NO crea nueva)
mbt build
cf deploy mta_archives/*.mtar

# Git push
git add .
git commit -m "feat: descripción del cambio"
git push origin main
```

## 📋 Checklist Pre-Deployment

- [ ] Módulo `deployer` en mta.yaml
- [ ] Approuter en carpeta separada
- [ ] xs-security.json configurado
- [ ] Destino IQT_800 existe en BTP
- [ ] Cloud Connector activo
- [ ] NO usar $orderby sin verificar metadata
- [ ] Filtros de fecha en cliente

## 🐛 Troubleshooting

### App no aparece en cf html5-list
**Causa**: Falta módulo deployer
**Solución**: Verificar mta.yaml tiene `ui5-gantt-mantenimiento-mejorado-deployer`

### Error 400 en OData
**Causa**: $orderby con campo inexistente
**Solución**: Remover $orderby, ordenar en cliente

### Error 503 en /sap/bc/lrep/
**Es normal** - Servicios opcionales no configurados

### Git authentication failed
**Solución**: Usar Personal Access Token como password

## 📚 Recursos

- [SAPUI5 SDK](https://sapui5.hana.ondemand.com/)
- [Gantt Chart API](https://sapui5.hana.ondemand.com/#/api/sap.gantt.simple)
- [BTP Documentation](https://help.sap.com/docs/btp)
- [MTA Guide](https://help.sap.com/docs/btp/sap-business-technology-platform/multitarget-applications)

## 👥 Autor

**MisterSAPPM** - sapiaexpert

## 📝 Licencia

Proyecto privado - Todos los derechos reservados

## 🔗 Repository

https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado

---

**Última actualización**: 2025-01-21
