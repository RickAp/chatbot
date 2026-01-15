# ChatBot - Bot Conversacional

Bot conversacional con React/Next.js, Node/Express y PostgreSQL.

## Requisitos

- Docker Desktop

## Instalación y Ejecución

```bash
docker-compose up --build
```

Esperar a que todos los servicios inicien y acceder a:
- Frontend: http://localhost:3000
- Backend API: http://localhost:4000

## Arquitectura

```
├── frontend/          # Next.js + React
├── backend/           # Express + Node.js
│   └── db/init.sql    # Preguntas iniciales
└── docker-compose.yml # Orquestación
```

## API REST

| Endpoint | Método | Descripción |
|----------|--------|-------------|
| /api/auth/token | POST | Obtener token JWT |
| /api/chat | POST | Enviar mensaje al bot |
| /api/questions | GET | Listar preguntas |
| /api/questions | POST | Agregar pregunta |

## Proceso de Entrenamiento

Para agregar nuevas preguntas al bot:

### Opción 1: SQL directo

```sql
INSERT INTO questions (keywords, question, answer) VALUES
(ARRAY['palabra1', 'palabra2', 'palabra3'], 
'¿Pregunta de ejemplo?', 
'Respuesta de ejemplo.');
```

### Opción 2: API REST

```bash
curl -X POST http://localhost:4000/api/questions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -d '{
    "keywords": ["palabra1", "palabra2"],
    "question": "¿Pregunta de ejemplo?",
    "answer": "Respuesta de ejemplo."
  }'
```

## Funcionamiento del Matching

El bot utiliza un algoritmo de coincidencia por palabras clave:

1. Normaliza el mensaje del usuario (minúsculas, sin acentos)
2. Extrae las palabras del mensaje
3. Compara cada palabra con los keywords de cada pregunta
4. Asigna puntuación: +1 por coincidencia parcial, +2 por coincidencia exacta
5. Retorna la respuesta con mayor puntuación
6. Si no hay coincidencias, indica que no comprendió la consulta

## Preguntas Disponibles

1. Saludos (hola, buenos días, etc.)
2. Horario de atención
3. Contacto (teléfono, WhatsApp)
4. Ubicación/Dirección
5. Precios/Costos
6. Servicios ofrecidos
7. Métodos de pago
8. Quejas y reclamos
9. Agendar citas
10. Tiempo de entrega
11. Garantías
12. Ayuda general
13. Agradecimientos
14. Despedidas

