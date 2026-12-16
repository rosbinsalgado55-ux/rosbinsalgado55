## Impulsa360 | Plataforma para construir negocios

Impulsa360 es un espacio de aprendizaje y planificación para convertir una idea en un negocio: validar demanda, definir un modelo, calcular costos, construir marca, comparar proveedores y organizar contactos.

## Funciones de esta primera versión

- Ruta empresarial de ocho etapas.
- Explorador de ideas con escenarios ilustrativos de capital.
- Calculadora de margen bruto, punto de equilibrio y proyección mensual.
- Constructor de concepto de marca y checklist de revisión para Honduras.
- Comparador de cotizaciones de proveedores.
- Registro de clientes, aliados y contactos.
- Academia con lecciones y tareas prácticas.

## Ejecutar localmente

```powershell
npm install
npm run dev
```

Abre la dirección que muestre Vite, normalmente http://localhost:5173/.

## Estado y seguridad

Esta primera versión es una aplicación frontend de demostración. Guarda los datos en localStorage del navegador. Todavía no sincroniza datos entre dispositivos ni tiene autenticación conectada.

La migración inicial para Supabase está en supabase/migrations/. Se preparó con Row Level Security (RLS) y reglas de propiedad por usuario; no se debe ejecutar hasta conectar el proyecto Supabase independiente de Impulsa360.

Nunca publiques una clave service_role o secret key en el navegador. La integración cliente usará una publishable key y políticas RLS; los secretos permanecerán en funciones de servidor.

Los montos de ideas son ejemplos, no cotizaciones ni promesas de rentabilidad. Los trámites legales hondureños deben confirmarse con las fuentes oficiales y según la actividad de cada empresa.

## Fuentes de Honduras

- [SENPRENDE: formalización](https://senprende.hn/formalizacion)
- [Mi Empresa en Línea](https://miempresaenlinea.org/)
- [SAR: RTN](https://www.sar.gob.hn/registro-tributario-nacional-rtn/)
- [Instituto de la Propiedad](https://www.ip.gob.hn/)
- [Trámite de registro de marca](https://tramites.diger.gob.hn/api/LandingPage/DetalleTramite/368)
- [ARSA](https://arsa.gob.hn/)

## Próximas etapas

1. Crear o seleccionar el proyecto Supabase exclusivo y conectar Auth.
2. Sincronizar los planes, tareas, proveedores, contactos y progreso con RLS.
3. Ampliar el directorio de proveedores según producto, país y presupuesto.
4. Agregar un tutor empresarial con IA mediante una Edge Function segura.
5. Incorporar exportación de planes y métricas de negocio.
