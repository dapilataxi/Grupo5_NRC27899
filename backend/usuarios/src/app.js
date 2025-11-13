require('dotenv').config(); // Cargar variables de entorno
const express = require('express');
const bodyParser = require('body-parser');
const cors = require('cors');

const userRoutes = require('./routes/userRoutes'); // Rutas del microservicio
const { connectDB } = require('../config/db');  // Configuración de la base de datos

const app = express();

// Middleware
// Añadimos los orígenes usados en desarrollo (frontend en 3000, posible puerto 3001 u otros).
// En producción restringir o configurar correctamente los orígenes.
const corsOptions = {
  origin: ['http://localhost:3000', 'http://localhost:3001'], // Orígenes de confianza en dev
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'], // Incluimos OPTIONS para preflight
  allowedHeaders: ['Content-Type', 'Authorization'], // Encabezados permitidos
  credentials: true, // Permitir cookies/credenciales si se usan
};

app.use(cors(corsOptions));
// Responder correctamente a las peticiones preflight
app.options('*', cors(corsOptions));

app.use(bodyParser.json());

// Rutas
app.use('/api/usuarios', userRoutes);

// Conectar a la base de datos
connectDB();

// Puerto de escucha
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Servidor de Usuarios corriendo en el puerto ${PORT}`));