# SpeakUS | Plataforma de aprendizaje de inglés estadounidense

SpeakUS es un proyecto web enfocado en practicar inglés de Estados Unidos con una experiencia visual moderna y ejercicios organizados por nivel. La primera versión reúne vocabulario diario, ejemplos, lectura en voz alta, reconocimiento de voz y conversaciones guiadas.

> **Estado:** prototipo frontend funcional. La conversación está guiada con respuestas preparadas; todavía no utiliza un modelo de IA en tiempo real.

## Funciones principales

- **Aprendizaje por nivel:** A1, A2, B1, B2 y C1.
- **Vocabulario diario:** palabras con traducción, significado, transcripción fonética y ejemplos.
- **Pronunciación:** reproducción de audio en inglés estadounidense (`en-US`) mediante las voces disponibles en el navegador.
- **Palabras favoritas:** guarda expresiones para repasarlas después.
- **Práctica de lectura:** textos organizados por nivel y lectura con reconocimiento de voz cuando el navegador lo permite.
- **Conversaciones guiadas:** situaciones de la vida diaria, aeropuerto, entrevistas de trabajo y compras.
- **Seguimiento personal:** registra ejercicios y progreso en el almacenamiento local del navegador.
- **Diseño adaptable:** pensado para computadoras, tabletas y teléfonos.

## Tecnologías

HTML5 · CSS3 · JavaScript · Vite · Web Speech API · localStorage

## Ejecutar el proyecto

Necesitas tener Node.js instalado. Desde una terminal, entra a esta carpeta y ejecuta:

```bash
npm install
npm run dev
```

Abre en el navegador la dirección local que indique Vite, normalmente `http://localhost:5173/`.

Para generar la versión de producción:

```bash
npm run build
```

Los archivos optimizados se generan dentro de `dist/`.

## Estructura

```text
SpeakUS/
├── index.html
├── style.css
├── app.js
├── package.json
├── .gitignore
└── README.md
```

## Alcance y privacidad de esta versión

El reconocimiento de voz depende del navegador, del dispositivo, de los permisos del micrófono y de la conexión. La comparación de lectura es orientativa; no equivale a una evaluación fonética profesional.

Las conversaciones usan respuestas preparadas y no son un tutor generativo. El progreso y las palabras favoritas se guardan en `localStorage`, por lo que no se sincronizan entre dispositivos. Esta versión no incluye cuentas de usuario ni una base de datos en la nube.

Una futura integración de IA deberá realizarse mediante un backend seguro. Las claves privadas nunca deben colocarse en archivos JavaScript, HTML o CSS públicos.

---

Proyecto de portafolio desarrollado por **Rosbin Bueso**.
