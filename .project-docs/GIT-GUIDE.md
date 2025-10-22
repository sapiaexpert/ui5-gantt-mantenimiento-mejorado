# Guía de Git - UI5 Gantt Mejorado

## 🎯 Objetivo

Configurar Git y subir el proyecto a GitHub para luego trabajar en SAP BAS.

## 📋 Pre-requisitos

### 1. Crear Repositorio en GitHub

1. Ir a https://github.com/sapiaexpert
2. Click en "New repository"
3. **Repository name**: `ui5-gantt-mantenimiento-mejorado`
4. **Description**: "SAP UI5 Gantt Chart Mejorado para Órdenes de Mantenimiento"
5. **Visibility**: Private
6. ❌ NO marcar "Initialize with README"
7. Click "Create repository"

### 2. Crear Personal Access Token

1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Click "Generate new token (classic)"
3. **Note**: "UI5 Gantt Mejorado - Full Access"
4. **Expiration**: 90 days
5. **Scopes**:
   - [x] repo (todos los sub-scopes)
   - [x] workflow
6. Click "Generate token"
7. **⚠️ COPIAR TOKEN** - Solo se muestra una vez!

```
Ejemplo: ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

## 🚀 Configuración Inicial de Git

### PASO 1: Configurar Git Global

```bash
# Configurar nombre
git config --global user.name "sapiaexpert"

# Configurar email (debe coincidir con GitHub)
git config --global user.email "tu-email@example.com"

# Guardar credenciales
git config --global credential.helper store

# Verificar configuración
git config --list
```

### PASO 2: Inicializar Repositorio Local

```bash
# Navegar al proyecto
cd D:\2024\GEMINI\MisterSAPPM\UI5Projects\ui5-gantt-mantenimiento-mejorado

# Inicializar Git
git init

# Verificar que .gitignore existe
type .gitignore

# Agregar todos los archivos
git add .

# Primer commit
git commit -m "feat: Initial commit - UI5 Gantt Mejorado"

# Verificar estado
git status
```

### PASO 3: Conectar con GitHub

```bash
# Renombrar rama a 'main'
git branch -M main

# Agregar remote
git remote add origin https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado.git

# Verificar remote
git remote -v
```

### PASO 4: Push Inicial

```bash
# Push inicial
git push -u origin main

# Cuando pida credenciales:
# Username: sapiaexpert
# Password: [PEGAR TU PERSONAL ACCESS TOKEN]
```

**⚠️ IMPORTANTE:**
- En "Password" NO pegar tu contraseña de GitHub
- En "Password" pegar el Personal Access Token que copiaste

## 🔄 Workflow de Trabajo

### Hacer Cambios

```bash
# 1. Pull para sincronizar (si trabajas en equipo)
git pull origin main

# 2. Hacer cambios en archivos
# ... editar código ...

# 3. Ver archivos modificados
git status

# 4. Agregar cambios
git add .
# O agregar archivos específicos:
git add webapp/controller/Main.controller.ts

# 5. Commit con mensaje descriptivo
git commit -m "feat: Agregar funcionalidad de exportación a Excel"

# 6. Push a GitHub
git push origin main
```

### Convenciones de Commits

Usar formato: `tipo: descripción`

**Tipos:**
- `feat:` - Nueva funcionalidad
- `fix:` - Corrección de bug
- `docs:` - Cambios en documentación
- `style:` - Cambios de formato (no afectan código)
- `refactor:` - Refactorización de código
- `test:` - Agregar tests
- `chore:` - Cambios en build, config, etc.

**Ejemplos:**
```bash
git commit -m "feat: Agregar filtro por planta"
git commit -m "fix: Corregir formato de fechas en Gantt"
git commit -m "docs: Actualizar README con nuevas instrucciones"
git commit -m "refactor: Mejorar performance de carga de datos"
```

## 🌿 Trabajo con Ramas (Branches)

### Crear Nueva Rama

```bash
# Crear rama para nueva funcionalidad
git checkout -b feature/exportar-excel

# Ver ramas
git branch

# Trabajar en la rama
# ... hacer cambios ...

# Commit en la rama
git add .
git commit -m "feat: Implementar exportación a Excel"

# Push de la rama
git push -u origin feature/exportar-excel
```

### Merge a Main

```bash
# 1. Volver a main
git checkout main

# 2. Pull para sincronizar
git pull origin main

# 3. Merge de la rama
git merge feature/exportar-excel

# 4. Push a main
git push origin main

# 5. Eliminar rama local (opcional)
git branch -d feature/exportar-excel

# 6. Eliminar rama remota (opcional)
git push origin --delete feature/exportar-excel
```

## 📦 Clonar en SAP BAS

### PASO 1: Abrir SAP BAS

1. Ir a https://iqt-iquantpayasyougo.eu10cf.applicationstudio.cloud.sap/
2. Login con credenciales BTP
3. Abrir Dev Space o crear uno nuevo

### PASO 2: Clonar Repositorio

```bash
# En terminal de BAS:

# Navegar a workspace
cd /home/user/projects

# Clonar repositorio
git clone https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado.git

# Cuando pida credenciales:
# Username: sapiaexpert
# Password: [TU PERSONAL ACCESS TOKEN]

# Navegar al proyecto
cd ui5-gantt-mantenimiento-mejorado

# Instalar dependencias
npm install
cd deployer && npm install && cd ..
```

### PASO 3: Configurar Git en BAS

```bash
# Configurar usuario
git config user.name "sapiaexpert"
git config user.email "tu-email@example.com"

# Guardar credenciales
git config credential.helper store
```

### PASO 4: Trabajar en BAS

```bash
# Hacer cambios
# ... editar en BAS ...

# Ver cambios
git status

# Commit
git add .
git commit -m "feat: Cambios desde BAS"

# Push
git push origin main
# Primera vez pedirá token, guardarlo
```

## 🔧 Comandos Útiles

### Ver Historial

```bash
# Ver commits
git log

# Ver commits en una línea
git log --oneline

# Ver últimos 5 commits
git log -5

# Ver cambios de un commit
git show <commit-hash>
```

### Deshacer Cambios

```bash
# Descartar cambios no guardados
git checkout -- archivo.ts

# Deshacer último commit (mantener cambios)
git reset --soft HEAD~1

# Deshacer último commit (descartar cambios)
git reset --hard HEAD~1

# Revertir commit específico
git revert <commit-hash>
```

### Sincronización

```bash
# Ver estado de sync con remote
git status

# Fetch (traer info sin merge)
git fetch origin

# Pull (traer y mergear)
git pull origin main

# Pull con rebase
git pull --rebase origin main
```

### Limpiar

```bash
# Ver archivos ignorados
git clean -n

# Eliminar archivos ignorados
git clean -f

# Incluir directorios
git clean -fd
```

## 🐛 Troubleshooting

### Error: "Authentication failed"

**Solución:**
```bash
# Borrar credenciales guardadas
git config --global --unset credential.helper

# Volver a configurar
git config --global credential.helper store

# Siguiente push pedirá credenciales nuevamente
git push origin main
# Username: sapiaexpert
# Password: [PEGAR TOKEN NUEVO]
```

### Error: "Remote origin already exists"

**Solución:**
```bash
# Ver remote actual
git remote -v

# Remover remote
git remote remove origin

# Agregar correcto
git remote add origin https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado.git
```

### Error: "Your branch is behind"

**Solución:**
```bash
# Pull primero
git pull origin main

# Si hay conflictos, resolverlos
# ... editar archivos ...

# Después push
git push origin main
```

### Error: "Merge conflict"

**Solución:**
```bash
# 1. Ver archivos con conflicto
git status

# 2. Abrir archivo y buscar:
# <<<<<<< HEAD
# Tu código
# =======
# Código del otro
# >>>>>>> branch-name

# 3. Editar manualmente, elegir qué código mantener

# 4. Agregar archivo resuelto
git add archivo-resuelto.ts

# 5. Commit del merge
git commit -m "fix: Resolver conflicto de merge"

# 6. Push
git push origin main
```

## 📋 Checklist Git Setup

- [ ] Repositorio creado en GitHub
- [ ] Personal Access Token generado y guardado
- [ ] Git configurado localmente
- [ ] .gitignore incluido
- [ ] Primer commit realizado
- [ ] Push inicial exitoso
- [ ] Repositorio visible en GitHub
- [ ] README.md visible en GitHub

## 🔗 URLs Importantes

- **GitHub Repo**: https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado
- **GitHub Settings**: https://github.com/settings/tokens
- **SAP BAS**: https://iqt-iquantpayasyougo.eu10cf.applicationstudio.cloud.sap/

## 📝 Archivo .gitignore Verificado

Asegúrate que `.gitignore` incluya:

```gitignore
# Dependencies
node_modules/
package-lock.json

# Build
dist/
mta_archives/
resources/
.mta/

# IDE
.vscode/
.idea/
.che/

# Temp
tmp/
temp/
```

## 🎉 Setup Exitoso

Si completaste todos los pasos:

✅ Proyecto en GitHub
✅ Git configurado
✅ Puede hacer push/pull
✅ Listo para trabajar en BAS

**Próximos pasos:**
1. Clonar en SAP BAS
2. Trabajar en BAS
3. Push cambios desde BAS
4. Deploy desde BAS a BTP

---

**⚠️ IMPORTANTE:**
- Nunca commitear `node_modules/`
- Nunca commitear archivos `.mtar`
- Siempre usar Personal Access Token, NO password
- Token expira cada 90 días, crear nuevo
