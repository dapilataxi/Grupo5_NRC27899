-- Crear tabla de roles
CREATE TABLE IF NOT EXISTS roles (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL
);

-- Insertar roles por defecto
INSERT INTO roles (nombre) VALUES ('admin'), ('cliente') ON CONFLICT (nombre) DO NOTHING;

-- Crear tabla de usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    rol_id INT NOT NULL,
    fecha_nacimiento DATE,
    direccion VARCHAR(255),
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (rol_id) REFERENCES roles(id)
);

-- Crear tabla de datos financieros
CREATE TABLE IF NOT EXISTS datos_financieros (
    id SERIAL PRIMARY KEY,
    usuario_id INT NOT NULL UNIQUE,
    ingresos_mensuales DECIMAL(10, 2),
    numero_cuenta VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- Crear tabla de historial crediticio
CREATE TABLE IF NOT EXISTS historial_crediticio (
    id SERIAL PRIMARY KEY,
    usuario_id INT NOT NULL,
    descripcion VARCHAR(255),
    puntaje_crediticio INT,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- Crear índices
CREATE INDEX IF NOT EXISTS idx_usuarios_email ON usuarios(email);
CREATE INDEX IF NOT EXISTS idx_usuarios_rol_id ON usuarios(rol_id);
CREATE INDEX IF NOT EXISTS idx_datos_financieros_usuario_id ON datos_financieros(usuario_id);
CREATE INDEX IF NOT EXISTS idx_historial_crediticio_usuario_id ON historial_crediticio(usuario_id);
