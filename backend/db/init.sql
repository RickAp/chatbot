CREATE TABLE IF NOT EXISTS questions (
    id SERIAL PRIMARY KEY,
    keywords TEXT[] NOT NULL,
    question TEXT NOT NULL,
    answer TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS conversations (
    id SERIAL PRIMARY KEY,
    session_id VARCHAR(255) NOT NULL,
    user_message TEXT NOT NULL,
    bot_response TEXT NOT NULL,
    matched_question_id INTEGER REFERENCES questions(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO questions (keywords, question, answer) VALUES
(ARRAY['hola', 'saludos', 'buenos dias', 'buenas tardes', 'buenas noches', 'hey'], 
'Saludo', 
'¡Hola! Soy tu asistente virtual. ¿En qué puedo ayudarte hoy?'),

(ARRAY['horario', 'atencion', 'abierto', 'cerrado', 'hora', 'abren', 'cierran'], 
'¿Cuál es el horario de atención?', 
'Nuestro horario de atención es de lunes a viernes de 8:00 AM a 6:00 PM y sábados de 9:00 AM a 1:00 PM.'),

(ARRAY['contacto', 'telefono', 'llamar', 'numero', 'celular', 'whatsapp'], 
'¿Cómo puedo contactarlos?', 
'Puedes contactarnos al teléfono (555) 123-4567 o por WhatsApp al mismo número. También puedes escribirnos a contacto@empresa.com'),

(ARRAY['ubicacion', 'direccion', 'donde', 'lugar', 'oficina', 'sucursal', 'llegar'], 
'¿Dónde están ubicados?', 
'Estamos ubicados en Avenida Principal #123, Edificio Central, Piso 5. Puedes encontrarnos fácilmente con Google Maps.'),

(ARRAY['precio', 'costo', 'cuanto', 'vale', 'tarifa', 'cobran', 'pagar'], 
'¿Cuáles son los precios?', 
'Nuestros precios varían según el servicio. Te invito a revisar nuestra sección de precios en la web o contactarnos para una cotización personalizada.'),

(ARRAY['servicio', 'servicios', 'ofrecen', 'hacen', 'productos', 'venden'], 
'¿Qué servicios ofrecen?', 
'Ofrecemos consultoría empresarial, desarrollo de software, soporte técnico y capacitaciones. ¿Te gustaría saber más sobre alguno en particular?'),

(ARRAY['pago', 'pagar', 'tarjeta', 'efectivo', 'transferencia', 'metodo', 'forma'], 
'¿Qué métodos de pago aceptan?', 
'Aceptamos efectivo, tarjetas de crédito/débito, transferencias bancarias y pagos por PayPal. También ofrecemos planes de financiamiento.'),

(ARRAY['queja', 'reclamo', 'problema', 'inconveniente', 'mal', 'error', 'falla'], 
'Tengo una queja o reclamo', 
'Lamentamos cualquier inconveniente. Por favor, describe tu situación y la canalizaremos al departamento correspondiente. También puedes llamar a nuestra línea de atención al cliente.'),

(ARRAY['cita', 'agendar', 'reservar', 'turno', 'disponibilidad', 'agenda'], 
'¿Cómo puedo agendar una cita?', 
'Puedes agendar una cita llamando al (555) 123-4567, por nuestro formulario web o directamente por WhatsApp. ¿Te gustaría que te ayude a programar una?'),

(ARRAY['tiempo', 'demora', 'tarda', 'entrega', 'cuando', 'plazo', 'dias'], 
'¿Cuánto tiempo tarda el servicio?', 
'El tiempo de entrega depende del servicio contratado. Generalmente, los servicios estándar toman de 3 a 5 días hábiles. Para proyectos especiales, te daremos un cronograma personalizado.'),

(ARRAY['garantia', 'devolucion', 'reembolso', 'cambio', 'politica'], 
'¿Tienen garantía?', 
'Sí, todos nuestros servicios incluyen garantía de satisfacción. Si no estás conforme, tienes 30 días para solicitar ajustes o reembolso según nuestras políticas.'),

(ARRAY['ayuda', 'soporte', 'asistencia', 'necesito', 'auxilio'], 
'Necesito ayuda', 
'¡Claro que sí! Estoy aquí para ayudarte. Por favor, cuéntame más sobre lo que necesitas y haré lo posible por asistirte.'),

(ARRAY['gracias', 'agradezco', 'excelente', 'genial', 'perfecto'], 
'Agradecimiento', 
'¡De nada! Ha sido un placer ayudarte. Si tienes más preguntas en el futuro, no dudes en contactarnos. ¡Que tengas un excelente día!'),

(ARRAY['adios', 'bye', 'hasta luego', 'chao', 'despedida', 'nos vemos'], 
'Despedida', 
'¡Hasta pronto! Gracias por comunicarte con nosotros. ¡Que tengas un excelente día!');

