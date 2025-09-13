# Ruby Simple F** Framework

## Instalación y Setup

### Requisitos
- Ruby 3.0+ y Bundler
- Git

### 1) Clonar e instalar dependencias

```bash
git clone <repository-url>
cd ruby-simple-ff
bundle install
```

### 2) Ejecutar en desarrollo

```bash
# Puerto por defecto: 4567
rake dev
open http://localhost:4567
```

**Opciones de desarrollo:**
```bash
# Desarrollo normal
rake dev

# Desarrollo con login forzado (útil para testing)
rake dev:login

# Ver todas las tareas disponibles
rake help
```

Auto-reload opcional:
```bash
bundle exec rerun -p 4567 ruby app.rb
```

### 3) Ejecutar en producción
Run command:
```bash
# en segundo plano con nohup (simple)
nohup rake production &> /dev/null &
```

### 4) Consola
Run command:
```bash
rake console
```

### 5) Configuración
Variables de entorno recomendadas (producción):
```bash
SESSION_SECRET=tu_secreto
CONTENTOR_API_KEY=tu_api_key_core
CONTENTOR_FEED_ID=tu_feed_id

GOOGLE_CLIENT_ID=tu_api_key
GOOGLE_CLIENT_SECRET=tu_secreto
```

## Tareas disponibles

```bash
rake help              # Mostrar ayuda
rake dev               # Iniciar servidor en modo desarrollo
rake production        # Iniciar servidor en modo producción
rake console           # Iniciar consola
```

