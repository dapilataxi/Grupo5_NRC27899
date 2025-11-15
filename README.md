# Guia Deployment Laravel con Docker


## 1️⃣ **CLONAR PROYECTO DESDE GITHUB**

### **1.1 Clonar el repositorio**
```bash
# Clonar proyecto
git clone https://github.com/dapilataxi/Grupo5_NRC27899
```

### **1.2 Entrar en la carpeta de los 3 proyectos para el backend**
```bash
cd backend/usuarios
cd backend/pagos
cd backend/prestamos
```

### **1.3 Correr los 3 microservicios**
```bash
npm start
```

### **1.4 Entrar al proyecto de FrontEnd**
```bash
cd frontend-plataforma
```

### **1.5 Correer el FrontEnd**
```bash
npm run dev
```

### **1.6 En caso de haber errores, resolver dependencias**
```bash
npm install
```

---

## 2️⃣ **Para deploy en Docker**

### **2.1 Clonar el proyecto**
```bash
# Clonar proyecto
git clone https://github.com/dapilataxi/Grupo5_NRC27899
```

## 3️⃣ **CONSTRUIR Y LEVANTAR LA APLICACIÓN**

### **3.1 Construir las imágenes Docker**
```bash
# Construir imágenes desde el Dockerfile
docker-compose up --build                                                  

# Ver que se construyó correctamente
docker images
```

### **3.2 Levantar todos los servicios**
```bash

# Verificar que todos estén corriendo
docker compose ps
```
### **4.3 Crear usuario administrador**
```bash

# Registrar un usuario en la página del aplicativo
# Acceder a la base de datos de usuario
psql -h localhost -p 5435 -U postgres -d usuarios

# Cambiar el rol con el siguiente script
UPDATE usuarios
SET rol_id = (SELECT id FROM roles WHERE nombre = 'admin')
WHERE email = 'usuario@dominio.com';
```

### **4.2 Acceder a la aplicación**
- **Con IP**: `http://IP_DEL_SERVIDOR:3000`
- **Con dominio**: `http://dominio.com:3000`


