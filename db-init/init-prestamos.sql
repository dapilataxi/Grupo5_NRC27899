-- Crear tabla de prestamos
CREATE TABLE IF NOT EXISTS prestamos (
    id SERIAL PRIMARY KEY,
    usuario_id INT NOT NULL,
    monto DECIMAL(10, 2) NOT NULL,
    tasa DECIMAL(5, 2) NOT NULL,
    plazo INT NOT NULL,
    cuota_mensual DECIMAL(10, 2),
    estado VARCHAR(50) DEFAULT 'pendiente_aprobacion',
    fecha_inicio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Crear tabla de amortización
CREATE TABLE IF NOT EXISTS amortizacion (
    id SERIAL PRIMARY KEY,
    prestamo_id INT NOT NULL,
    numero_cuota INT,
    monto_cuota DECIMAL(10, 2),
    saldo_restante DECIMAL(10, 2),
    fecha_pago TIMESTAMP,
    estado VARCHAR(50) DEFAULT 'pendiente',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (prestamo_id) REFERENCES prestamos(id) ON DELETE CASCADE
);

-- Crear índices
CREATE INDEX IF NOT EXISTS idx_prestamos_usuario_id ON prestamos(usuario_id);
CREATE INDEX IF NOT EXISTS idx_prestamos_estado ON prestamos(estado);
CREATE INDEX IF NOT EXISTS idx_amortizacion_prestamo_id ON amortizacion(prestamo_id);
CREATE INDEX IF NOT EXISTS idx_amortizacion_estado ON amortizacion(estado);
