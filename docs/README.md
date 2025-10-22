# UI5 Gantt Mantenimiento Mejorado

## 📋 Descripción del Proyecto

Aplicación SAP UI5 con TypeScript para visualizar órdenes de mantenimiento en formato Gantt Chart, consumiendo el servicio OData API_MAINTENANCEORDER desde SAP ERP via Cloud Connector.

## 🎯 Características Principales

### Funcionalidades
- ✅ Carga de 200 órdenes de mantenimiento iniciales
- ✅ Visualización en Gantt Chart interactivo
- ✅ Tabla detallada con todas las columnas relevantes
- ✅ Filtrado por rango de fechas (en cliente)
- ✅ Código de colores por prioridad:
  - 🔴 Rojo: Prioridad 1 (Crítico)
  - 🟠 Naranja: Prioridad 2 (Alto)
  - 🔵 Azul: Otras prioridades (Normal)
- ✅ Estadísticas en tiempo real
- ✅ Diseño responsive

### Tecnologías
- **Framework**: SAPUI5 1.141.1
- **Lenguaje**: TypeScript 5.3
- **Deployment**: MTA (Multi-Target Application)
- **Plataforma**: SAP BTP Cloud Foundry
- **Servicio OData**: API_MAINTENANCEORDER V2
- **Destination**: IQT_800

## 📁 Estructura del Proyecto

```
ui5-gantt-mantenimiento-mejorado/
├── docs/                          # Documentación del proyecto
│   ├── README.md                  # Este archivo
│   ├── ARCHITECTURE.md            # Arquitectura técnica
│   ├── DEPLOYMENT.md              # Guía de deployment
│   └── TROUBLESHOOTING.md         # Solución de problemas
├── deployer/                      # ⚠️ OBLIGATORIO para MTA
│   ├── package.json
│   └── manifest.yaml
├── webapp/                        # Código fuente UI5
│   ├── controller/
│   │   ├── BaseController.ts
│   │   ├── App.controller.ts
│   │   └── Main.controller.ts
│   ├── view/
│   │   ├── App.view.xml
│   │   └── Main.view.xml
│   ├── i18n/
│   │   └── i18n.properties
│   ├── css/
│   │   └── style.css
│   ├── model/                     # (Para futuros modelos)
│   ├── Component.ts
│   ├── manifest.json
│   └── index.html
├── mta.yaml                       # Configuración MTA
├── xs-security.json               # Seguridad XSUAA
├── package.json
├── ui5.yaml
├── tsconfig.json
└── .gitignore
```

## 🚀 Inicio Rápido

### Prerrequisitos
- Node.js 18+ o 20+
- Cloud Foundry CLI
- MBT (Multi-Target Build Tool)
- Git
- Acceso a SAP BTP

### Instalación Local

```bash
# 1. Clonar el repositorio
git clone https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado.git
cd ui5-gantt-mantenimiento-mejorado

# 2. Instalar dependencias
npm install

# 3. Instalar dependencias del deployer
cd deployer
npm install
cd ..

# 4. Ejecutar localmente
npm run serve
```

### Build y Deploy a BTP

```bash
# 1. Build MTA
mbt build

# 2. Deploy a Cloud Foundry
cf deploy mta_archives/*.mtar

# 3. Verificar deployment
cf apps
cf html5-list -di ui5-gantt-mantenimiento-mejorado-destination -u
```

## 🔧 Configuración

### Destination en BTP (IQT_800)
```
Name: IQT_800
Type: HTTP
URL: http://your-sap-system:8000
Proxy Type: OnPremise
Authentication: BasicAuthentication
User: YOUR_USER
Password: YOUR_PASSWORD
```

### Cloud Connector
- **Location ID**: (según tu configuración)
- **Virtual Host**: your-sap-system
- **Virtual Port**: 8000
- **Internal Host**: IP interna de SAP
- **Internal Port**: 8000

## 📊 Campos OData Utilizados

```javascript
MaintenanceOrder           // ID de la orden
MaintenanceOrderType       // Tipo de orden
MaintenanceOrderDesc       // Descripción
MaintOrdBasicStartDate     // Fecha inicio
MaintOrdBasicEndDate       // Fecha fin
MaintPriority              // Prioridad (1=crítico, 2=alto)
Equipment                  // ID del equipo
EquipmentName              // Nombre del equipo
MaintenancePlant           // Planta
MaintOrdPersonResponsible  // Responsable
```

## 🐛 Troubleshooting

### Problema: App no aparece en html5-list
**Solución**: Verificar que `mta.yaml` incluya el módulo `deployer`

### Problema: Error 400 en OData
**Solución**: NO usar `$orderby` - ordenar en cliente

### Problema: Gantt no muestra datos
**Solución**: Verificar en console (F12) si llegan datos y si tienen fechas válidas

## 📝 Scripts Disponibles

```bash
npm run build          # Build de producción
npm run serve          # Servidor local
npm run watch          # Servidor con auto-reload
npm run build:mta      # Build MTA
npm run ts-typecheck   # Verificar TypeScript
```

## 🔐 Seguridad

La aplicación usa XSUAA para autenticación. Los roles definidos:
- **GanttViewerMejorado**: Ver Gantt Chart y órdenes

## 📚 Documentación Adicional

- [Arquitectura Técnica](./ARCHITECTURE.md)
- [Guía de Deployment](./DEPLOYMENT.md)
- [Troubleshooting](./TROUBLESHOOTING.md)

## 👨‍💻 Desarrollo

### Mejores Prácticas Aplicadas
1. ✅ TypeScript estricto
2. ✅ Filtrado en cliente (NO en servidor OData)
3. ✅ Uso de `$top` para limitar resultados
4. ✅ NO usar `$orderby` sin verificar metadata
5. ✅ Módulo deployer obligatorio en MTA
6. ✅ Approuter en carpeta separada (cuando aplique)

### Próximas Mejoras
- [ ] Exportación a Excel
- [ ] Búsqueda avanzada
- [ ] Filtros adicionales (equipo, planta, responsable)
- [ ] Gráficos estadísticos
- [ ] Notificaciones de órdenes críticas

## 📞 Soporte

Para problemas o consultas:
- **GitHub Issues**: https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado/issues
- **Documentación**: Ver carpeta `docs/`

## 📄 Licencia

Uso interno - IQUANT SRL

---

**Última actualización**: Octubre 2024  
**Versión**: 1.0.0  
**Autor**: IQUANT Development Team
