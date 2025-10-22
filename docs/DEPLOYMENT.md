# Guía de Deployment - UI5 Gantt Mantenimiento Mejorado

## 🎯 Prerequisitos

### Software Requerido
- ✅ Node.js 18.x o 20.x
- ✅ npm 9.x o superior
- ✅ Cloud Foundry CLI 8.x
- ✅ MBT (Multi-Target Build Tool) 1.2.x
- ✅ Git 2.x
- ✅ TypeScript 5.3.x

### Accesos Necesarios
- ✅ Cuenta SAP BTP (Trial o Productive)
- ✅ Espacio CF con suficiente cuota
- ✅ Permisos de Space Developer
- ✅ Acceso a Cloud Connector (para SAP on-premise)

### Verificar Instalaciones
```bash
node --version          # v18.x o v20.x
npm --version           # 9.x+
cf --version            # 8.x+
mbt --version           # 1.2.x+
git --version           # 2.x+
tsc --version           # 5.3.x
```

## 📥 Setup Inicial

### 1. Clonar Repositorio
```bash
git clone https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado.git
cd ui5-gantt-mantenimiento-mejorado
```

### 2. Instalar Dependencias
```bash
# Dependencias principales
npm install

# Dependencias del deployer
cd deployer
npm install
cd ..
```

### 3. Verificar Estructura
```bash
# Debe mostrar:
# ├── deployer/ (con node_modules)
# ├── webapp/
# ├── mta.yaml
# ├── package.json
# ├── ui5.yaml
# ├── tsconfig.json
# └── xs-security.json

ls -la
```

## 🏗️ Build Local

### Desarrollo Local
```bash
# Iniciar servidor local (sin transpilación)
npm run serve

# Servidor con auto-reload
npm run watch

# Acceder en navegador
open http://localhost:8080
```

### Build de Producción
```bash
# Verificar TypeScript
npm run ts-typecheck

# Build UI5
npm run build

# Verificar carpeta dist/
ls -la dist/
```

## 🚀 Deployment a SAP BTP

### Paso 1: Login a Cloud Foundry
```bash
# Login a BTP
cf login -a https://api.cf.eu10-004.hana.ondemand.com

# Seleccionar organización y espacio
# Org: IQUANT_SRL_iquantpayasyougo
# Space: iqt
```

### Paso 2: Verificar Servicios Existentes
```bash
# Listar servicios en el espacio
cf services

# Debe existir:
# - gantt-connectivity (connectivity service)
```

### Paso 3: Build MTA
```bash
# Build completo
mbt build

# Verificar archivo generado
ls -la mta_archives/
# Debe crear: ui5-gantt-mantenimiento-mejorado_1.0.0.mtar
```

### Paso 4: Deploy a Cloud Foundry
```bash
# Deploy (puede tomar 5-10 minutos)
cf deploy mta_archives/ui5-gantt-mantenimiento-mejorado_1.0.0.mtar

# Observar logs
# ✅ Creating service "ui5-gantt-mantenimiento-mejorado-xsuaa"...
# ✅ Creating service "ui5-gantt-mantenimiento-mejorado-destination"...
# ✅ Creating service "ui5-gantt-mantenimiento-mejorado-html5-repo-host"...
# ✅ Uploading application "ui5-gantt-mantenimiento-mejorado-deployer"...
```

### Paso 5: Verificar Deployment
```bash
# 1. Verificar aplicaciones
cf apps
# Debe mostrar: ui5-gantt-mantenimiento-mejorado-deployer

# 2. Verificar servicios creados
cf services
# Debe mostrar:
# - ui5-gantt-mantenimiento-mejorado-xsuaa
# - ui5-gantt-mantenimiento-mejorado-destination
# - ui5-gantt-mantenimiento-mejorado-html5-repo-host
# - ui5-gantt-mantenimiento-mejorado-html5-repo-runtime
# - gantt-connectivity (existente)

# 3. Verificar HTML5 apps
cf html5-list -di ui5-gantt-mantenimiento-mejorado-destination -u
# Debe mostrar: ui5ganttmantenimientomejorado
```

## 🌐 Configurar Destination

### En SAP BTP Cockpit

1. **Navegar a**: 
   - Subaccount → Connectivity → Destinations

2. **Crear/Verificar Destination IQT_800**:
```properties
Name: IQT_800
Type: HTTP
URL: http://your-sap-system:8000
Proxy Type: OnPremise
Authentication: BasicAuthentication
User: YOUR_SAP_USER
Password: YOUR_SAP_PASSWORD

# Additional Properties
sap-client: 800
WebIDEEnabled: true
WebIDEUsage: odata_abap,odata_gen
HTML5.DynamicDestination: true
```

3. **Check Connection** → Debe retornar 200 OK

## 🔐 Configurar Cloud Connector

### En Cloud Connector UI

1. **Access Mapping**:
```
Virtual Host: your-sap-system
Virtual Port: 8000
Internal Host: <SAP_IP_INTERNA>
Internal Port: 8000
Protocol: HTTP
```

2. **Resources**:
```
Path: /sap/opu/odata
Access: Path and all sub-paths
```

3. **Principal Propagation**: Disabled (usar BasicAuth)

## 🔑 Asignar Roles

### En BTP Cockpit

1. **Navegar a**: Security → Role Collections

2. **Buscar**: `GanttViewerMejorado`

3. **Assign Users/Groups**:
   - Agregar usuarios que deben acceder
   - Ejemplo: `user@iquant.com`

## 🌍 Acceder a la Aplicación

### URL de Acceso

⚠️ **IMPORTANTE**: Como no hay Approuter en este proyecto, acceso directo:

```
https://LAUNCHPAD_URL/site#app-id
```

O desde Fiori Launchpad:
1. Navegar a tu Launchpad
2. Buscar "Gantt Mantenimiento Mejorado"
3. Click en tile

### Verificar Funcionamiento

1. ✅ App carga sin errores
2. ✅ Muestra estadísticas (Total Órdenes)
3. ✅ Gantt Chart se visualiza
4. ✅ Tabla muestra datos
5. ✅ Filtros funcionan
6. ✅ Console (F12) sin errores críticos

## 🔄 Actualizar Aplicación

### Workflow de Actualización

```bash
# 1. Hacer cambios en código
# ... editar archivos ...

# 2. Verificar TypeScript
npm run ts-typecheck

# 3. Test local
npm run serve

# 4. Build MTA
mbt build

# 5. Deploy (REEMPLAZA versión existente)
cf deploy mta_archives/ui5-gantt-mantenimiento-mejorado_1.0.0.mtar

# 6. Verificar
cf apps
cf html5-list -di ui5-gantt-mantenimiento-mejorado-destination -u

# 7. Git commit
git add .
git commit -m "feat: Descripción del cambio"
git push origin main
```

### ⚠️ IMPORTANTE: NO Crear Versiones Manualmente

```bash
# ❌ NUNCA hacer esto:
# - ui5-gantt-mantenimiento-v2
# - ui5-gantt-mantenimiento-v3

# ✅ SIEMPRE:
# - Mismo nombre en mta.yaml
# - cf deploy REEMPLAZA la versión existente
# - Git maneja el versionado de código
```

## 🗑️ Eliminar Deployment

### Undeploy Completo
```bash
# Undeploy MTA (elimina app y servicios)
cf undeploy ui5-gantt-mantenimiento-mejorado --delete-services

# Verificar eliminación
cf apps
cf services
```

### Eliminar Solo la App (mantener servicios)
```bash
# Eliminar app deployer
cf delete ui5-gantt-mantenimiento-mejorado-deployer -f

# Purgar HTML5 repo
cf html5-delete ui5ganttmantenimientomejorado -d ui5-gantt-mantenimiento-mejorado-destination
```

## 📊 Monitoring

### Ver Logs
```bash
# Logs del deployer
cf logs ui5-gantt-mantenimiento-mejorado-deployer --recent

# Stream de logs en tiempo real
cf logs ui5-gantt-mantenimiento-mejorado-deployer
```

### Verificar Estado de Servicios
```bash
# Estado detallado de servicio
cf service ui5-gantt-mantenimiento-mejorado-xsuaa

# Ver bindings
cf services
```

### Verificar Cuota
```bash
# Uso de cuota en el espacio
cf space iqt

# Cuota de memoria
cf quota
```

## 🐛 Troubleshooting Deployment

### Error: "Service already exists"
```bash
# Solución: Eliminar servicio existente
cf delete-service ui5-gantt-mantenimiento-mejorado-xsuaa -f
# Luego re-deploy
```

### Error: "Not enough quota"
```bash
# Solución 1: Liberar cuota
cf delete-orphaned-routes
cf delete OLD_APP -f

# Solución 2: Solicitar más cuota a BTP admin
```

### Error: "Deployer failed"
```bash
# Ver logs detallados
cf logs ui5-gantt-mantenimiento-mejorado-deployer --recent

# Verificar que deployer/package.json existe
ls -la deployer/

# Re-install dependencies
cd deployer && npm install && cd ..
```

### Error: "HTML5 app not found"
```bash
# Verificar upload
cf html5-list -di ui5-gantt-mantenimiento-mejorado-destination

# Si no aparece, verificar módulo deployer en mta.yaml
cat mta.yaml | grep deployer

# Re-deploy forzado
cf deploy mta_archives/*.mtar -f
```

## 📋 Checklist Pre-Deployment

```
☐ Node modules instalados (npm install)
☐ TypeScript sin errores (npm run ts-typecheck)
☐ Build local exitoso (npm run build)
☐ MTA build exitoso (mbt build)
☐ .mtar generado en mta_archives/
☐ Login a CF exitoso (cf login)
☐ Espacio correcto seleccionado
☐ Destination IQT_800 configurada
☐ Cloud Connector activo
☐ Servicios previos verificados (cf services)
```

## 📋 Checklist Post-Deployment

```
☐ cf apps muestra deployer
☐ cf services muestra todos los servicios
☐ cf html5-list muestra la app
☐ Destination IQT_800 activa en BTP Cockpit
☐ Roles asignados a usuarios
☐ App accesible desde URL
☐ Gantt Chart muestra datos
☐ Filtros funcionan correctamente
☐ Console sin errores críticos
☐ Git commit realizado
```

## 🚀 Pipeline CI/CD (Futuro)

### GitHub Actions Example
```yaml
name: Deploy to BTP

on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node
        uses: actions/setup-node@v3
        with:
          node-version: '20'
      
      - name: Install dependencies
        run: |
          npm ci
          cd deployer && npm ci
      
      - name: Build MTA
        run: mbt build
      
      - name: Deploy to CF
        run: |
          cf login -a $CF_API -u $CF_USER -p $CF_PASSWORD -o $CF_ORG -s $CF_SPACE
          cf deploy mta_archives/*.mtar
        env:
          CF_API: ${{ secrets.CF_API }}
          CF_USER: ${{ secrets.CF_USER }}
          CF_PASSWORD: ${{ secrets.CF_PASSWORD }}
          CF_ORG: ${{ secrets.CF_ORG }}
          CF_SPACE: ${{ secrets.CF_SPACE }}
```

## 📞 Soporte

Si tienes problemas durante el deployment:
1. Revisar logs: `cf logs APP_NAME --recent`
2. Verificar esta guía de troubleshooting
3. Consultar: [docs/TROUBLESHOOTING.md](./TROUBLESHOOTING.md)
4. Contactar: equipo de desarrollo

---

**Última actualización**: Octubre 2024  
**Versión del documento**: 1.0.0
