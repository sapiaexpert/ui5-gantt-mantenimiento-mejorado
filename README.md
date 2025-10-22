# UI5 Gantt Mantenimiento Mejorado

> Aplicación SAP UI5 con Gantt Chart para visualizar Órdenes de Mantenimiento

## 🚀 Quick Start

### Instalación Local

```bash
cd ui5-gantt-mantenimiento-mejorado
npm install
cd deployer && npm install && cd ..
npm run serve
```

### Deployment a BTP

```bash
mbt build
cf deploy mta_archives/*.mtar
```

## 📚 Documentación

Toda la documentación está en la carpeta `.project-docs/`:

- **[README.md](.project-docs/README.md)** - Descripción completa del proyecto
- **[DEPLOYMENT-GUIDE.md](.project-docs/DEPLOYMENT-GUIDE.md)** - Guía de deployment
- **[GIT-GUIDE.md](.project-docs/GIT-GUIDE.md)** - Guía de Git y GitHub
- **[SAP-BAS-GUIDE.md](.project-docs/SAP-BAS-GUIDE.md)** - Guía de SAP Business Application Studio

### Scripts de Automatización

En `.project-docs/scripts/`:

- `01-install-dependencies.bat` - Instalar todas las dependencias
- `02-git-init-push.bat` - Setup Git y push inicial
- `03-build-mta.bat` - Build MTA package
- `04-deploy-btp.bat` - Deploy a BTP
- `05-update-deploy.bat` - Update y redeploy

## 🎯 Características

- ✅ Gantt Chart interactivo con sap.gantt
- ✅ Colores por prioridad (Rojo, Naranja, Azul)
- ✅ Filtros de fecha (procesados en cliente)
- ✅ Tabla detallada con todas las propiedades
- ✅ Estadísticas y cards informativos
- ✅ Responsive design
- ✅ TypeScript
- ✅ MTA deployment-ready

## 🔧 Stack Tecnológico

- **SAPUI5**: 1.141.1
- **TypeScript**: 5.3+
- **sap.gantt**: Gantt Chart library
- **OData V2**: API_MAINTENANCEORDER
- **BTP**: Cloud Foundry

## 📊 Integración OData

- **Servicio**: API_MAINTENANCEORDER
- **Destino BTP**: IQT_800
- **Límite inicial**: 200 órdenes con $top
- **Filtros**: Procesados en cliente (JavaScript)

## 🌐 URLs

- **Producción**: https://gantt-approuter-mejorado.cfapps.eu10-004.hana.ondemand.com
- **GitHub**: https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado

## 👤 Autor

**MisterSAPPM** - sapiaexpert

## 📝 Licencia

Proyecto privado - Todos los derechos reservados
