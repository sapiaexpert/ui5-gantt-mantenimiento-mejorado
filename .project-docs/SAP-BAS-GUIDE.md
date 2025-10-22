# Guía SAP BAS - UI5 Gantt Mejorado

## 🎯 Objetivo

Trabajar con el proyecto en SAP Business Application Studio (BAS).

## 📋 Acceso a SAP BAS

### URL
```
https://iqt-iquantpayasyougo.eu10cf.applicationstudio.cloud.sap/
```

### Credenciales
- **Usuario**: Tu email de BTP
- **Password**: Tu contraseña de BTP

## 🚀 Setup Inicial en BAS

### PASO 1: Crear/Abrir Dev Space

1. Login a BAS
2. **Si no tienes Dev Space:**
   - Click "Create Dev Space"
   - **Name**: `ui5-development`
   - **Type**: SAP Fiori
   - **Additional Extensions**:
     - [x] MTA Tools
     - [x] Cloud Foundry Tools
     - [x] Launchpad Module
   - Click "Create"
   - Esperar a que esté "RUNNING"
3. **Si ya tienes Dev Space:**
   - Click en el nombre para abrirlo

### PASO 2: Configurar Terminal

```bash
# Abrir terminal: Terminal → New Terminal

# Verificar Node.js
node --version
npm --version

# Verificar CF CLI
cf --version

# Verificar MBT
mbt --version

# Login a CF (si no lo has hecho)
cf login -a https://api.cf.eu10-004.hana.ondemand.com
# Usuario: tu-email
# Org: IQUANT_SRL_iquantpayasyougo
# Space: iqt
```

### PASO 3: Clonar Proyecto desde GitHub

```bash
# Navegar a workspace
cd /home/user/projects

# Clonar repositorio
git clone https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado.git

# Credenciales:
# Username: sapiaexpert
# Password: [TU PERSONAL ACCESS TOKEN]

# Navegar al proyecto
cd ui5-gantt-mantenimiento-mejorado

# Configurar Git
git config user.name "sapiaexpert"
git config user.email "tu-email@example.com"
git config credential.helper store
```

### PASO 4: Instalar Dependencias

```bash
# En la carpeta del proyecto
npm install

# Instalar deployer
cd deployer
npm install
cd ..

# Instalar approuter
cd ../gantt-approuter-mejorado
npm install
cd ../ui5-gantt-mantenimiento-mejorado
```

## 💻 Desarrollo en BAS

### Ejecutar Localmente

```bash
# Dentro del proyecto
npm run serve

# O con watch (auto-reload)
npm run watch
```

**Acceder:**
- Click en el popup que aparece
- O manualmente: buscar el puerto en "Ports" panel

### Estructura de Archivos en BAS

```
Explorer (Ctrl+Shift+E)
├── ui5-gantt-mantenimiento-mejorado/
│   ├── webapp/
│   │   ├── controller/      # Editar controllers aquí
│   │   ├── view/           # Editar views aquí
│   │   ├── i18n/           # Traducciones
│   │   ├── css/            # Estilos
│   │   └── manifest.json
│   ├── deployer/
│   ├── mta.yaml
│   └── package.json
└── gantt-approuter-mejorado/
```

### Editar Código

1. **Controllers** (TypeScript):
   - `webapp/controller/Main.controller.ts`
   - Auto-complete con Ctrl+Space
   - Save: Ctrl+S

2. **Views** (XML):
   - `webapp/view/Main.view.xml`
   - XML validation automática
   - Preview changes en npm run serve

3. **Styles** (CSS):
   - `webapp/css/style.css`

### Verificar Sintaxis TypeScript

```bash
# Check TypeScript errors
npm run ts-typecheck
```

## 🏗️ Build y Deploy desde BAS

### Build Local

```bash
# Build UI5 app
npm run build

# Verificar dist/
ls dist/
```

### Build MTA

```bash
# Build completo MTA
mbt build

# Verificar .mtar creado
ls mta_archives/
```

### Deploy a BTP

```bash
# Deploy (reemplaza versión existente)
cf deploy mta_archives/*.mtar

# Monitorear deployment
# Esperar 5-10 minutos...
```

### Verificar Deployment

```bash
# Ver apps
cf apps

# Ver HTML5 apps
cf html5-list -di ui5-gantt-mantenimiento-mejorado-destination -u

# Abrir en navegador
# https://gantt-approuter-mejorado.cfapps.eu10-004.hana.ondemand.com
```

## 🔄 Workflow de Desarrollo

### 1. Desarrollo Local

```bash
# Pull últimos cambios
git pull origin main

# Hacer cambios en código
# ... editar ...

# Ejecutar localmente para probar
npm run serve

# Verificar en navegador
# Click en popup o ir al puerto asignado
```

### 2. Commit y Push

```bash
# Ver archios modificados
git status

# Agregar cambios
git add .

# Commit
git commit -m "feat: Descripción del cambio"

# Push a GitHub
git push origin main
```

### 3. Build y Deploy

```bash
# Build MTA
mbt build

# Deploy a BTP
cf deploy mta_archives/*.mtar

# Verificar
cf apps
```

### 4. Test en Producción

```bash
# Abrir URL
# https://gantt-approuter-mejorado.cfapps.eu10-004.hana.ondemand.com

# Verificar:
# - App carga
# - Login funciona
# - Datos se muestran
# - Gantt renderiza
# - Filtros funcionan
```

## 🛠️ Herramientas BAS

### Command Palette

- **Abrir**: Ctrl+Shift+P (Windows) / Cmd+Shift+P (Mac)

**Comandos útiles:**
```
> CF: Login
> CF: Targets
> CF: Deploy
> MBT: Build
> Git: Pull
> Git: Push
> File: Save All
```

### Terminal Integrada

- **Abrir**: Ctrl+` (backtick)
- **Nueva terminal**: Ctrl+Shift+`
- **Split terminal**: Ctrl+Shift+5

### Source Control (Git)

- **Abrir**: Ctrl+Shift+G
- Ver cambios visuales
- Commit desde UI
- Push/Pull desde UI

### Debugging

1. Set breakpoint: Click en line number
2. F5: Start debugging
3. F10: Step over
4. F11: Step into
5. F12: Continue

## 📊 Paneles Útiles

### Explorer
- **Abrir**: Ctrl+Shift+E
- Ver estructura de archivos

### Search
- **Abrir**: Ctrl+Shift+F
- Buscar en todos los archivos

### Source Control
- **Abrir**: Ctrl+Shift+G
- Ver cambios Git

### Extensions
- **Abrir**: Ctrl+Shift+X
- Instalar extensiones útiles

## 🔧 Extensiones Recomendadas

En BAS, instalar:

1. **XML Tools** - Para editar views
2. **ESLint** - Linting JavaScript/TypeScript
3. **Prettier** - Formateo de código
4. **GitLens** - Mejoras de Git

```bash
# Instalar desde Command Palette:
# Ctrl+Shift+P → Extensions: Install Extensions
```

## 🐛 Troubleshooting BAS

### Dev Space no arranca

**Solución:**
1. Stop Dev Space
2. Wait 30 seconds
3. Start Dev Space
4. Si persiste, recrear Dev Space

### Terminal no responde

**Solución:**
```bash
# Kill terminal: Trash icon
# Abrir nueva: Ctrl+Shift+`
```

### npm install falla

**Solución:**
```bash
# Limpiar cache
npm cache clean --force

# Borrar node_modules
rm -rf node_modules package-lock.json

# Reinstalar
npm install
```

### Git credenciales no guardadas

**Solución:**
```bash
# Configurar credential helper
git config --global credential.helper store

# Próximo push guardará credenciales
git push origin main
```

### MBT build falla

**Verificar:**
```bash
# 1. Node modules instalados
ls node_modules/

# 2. Deployer modules
ls deployer/node_modules/

# 3. MBT instalado
mbt --version

# 4. Si falta, instalar:
npm install -g mbt
```

### CF deploy falla

**Verificar:**
```bash
# 1. Login a CF
cf target

# 2. Si no logueado:
cf login -a https://api.cf.eu10-004.hana.ondemand.com

# 3. Verificar org y space
cf target -o IQUANT_SRL_iquantpayasyougo -s iqt

# 4. Verificar .mtar existe
ls mta_archives/
```

## 💡 Tips y Tricks BAS

### Atajos Teclado

```
Ctrl+P          # Quick file open
Ctrl+Shift+P    # Command palette
Ctrl+`          # Toggle terminal
Ctrl+B          # Toggle sidebar
Ctrl+K Ctrl+S   # Keyboard shortcuts
Ctrl+/          # Toggle comment
Alt+Up/Down     # Move line up/down
Shift+Alt+Down  # Copy line down
Ctrl+D          # Select next occurrence
F2              # Rename symbol
```

### Multi-cursor

```
Alt+Click       # Add cursor
Ctrl+Alt+Down   # Add cursor below
Ctrl+Alt+Up     # Add cursor above
Ctrl+U          # Undo last cursor
```

### Formateo Código

```bash
# Formato automático
Shift+Alt+F

# O configurar auto-save con formato:
File → Preferences → Settings
→ Editor: Format On Save = true
```

### Snippets Útiles

Crear snippets personalizados:
File → Preferences → User Snippets → typescript.json

```json
{
  "UI5 Controller": {
    "prefix": "ui5ctrl",
    "body": [
      "import BaseController from \"./BaseController\";",
      "",
      "export default class ${1:ControllerName} extends BaseController {",
      "  public onInit(): void {",
      "    $0",
      "  }",
      "}"
    ]
  }
}
```

## 📋 Checklist Trabajo en BAS

- [ ] Dev Space corriendo
- [ ] CF logueado
- [ ] Proyecto clonado
- [ ] Dependencias instaladas
- [ ] npm run serve funciona
- [ ] Git configurado
- [ ] Puede hacer commit
- [ ] Puede hacer push
- [ ] MBT build funciona
- [ ] CF deploy funciona

## 🎓 Recursos BAS

- [BAS Documentation](https://help.sap.com/docs/bas)
- [BAS Tutorials](https://developers.sap.com/group.appstudio.html)
- [VSCode Keyboard Shortcuts](https://code.visualstudio.com/shortcuts/keyboard-shortcuts-windows.pdf)

## 🎉 Listo para Desarrollar

Si completaste el setup:

✅ BAS funcionando
✅ Proyecto clonado
✅ Puede ejecutar localmente
✅ Puede hacer build
✅ Puede deployar
✅ Git configurado

**¡A desarrollar!** 🚀

---

**Workflow Diario:**
1. Abrir BAS
2. Pull cambios: `git pull`
3. Desarrollar y probar: `npm run serve`
4. Commit y push: `git add . && git commit -m "..." && git push`
5. Deploy cuando listo: `mbt build && cf deploy mta_archives/*.mtar`
