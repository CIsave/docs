# Facturación

Simple, transparente, y solo pagas por lo que usas.

## Facturación por segundo

Cada job se factura por su duración exacta en segundos, según la tarifa indicada en [Runners](runners.md). Una ejecución de pruebas de 47 segundos cuesta 47 segundos, no un minuto completo.

## Plan gratuito: 1,500 minutos cada mes

- **1,500 minutos gratis al mes**, sin tarjeta de crédito.
- Los minutos se **normalizan a 2 vCPU**: un minuto en un runner de 1 o 2 vCPU consume 1 minuto gratis; un minuto en un runner de 4 vCPU consume 2.
- El plan gratuito cubre los runners de **1–4 vCPU**. Los de **8 vCPU o más son de pago** desde el primer segundo.
- La cuota se reinicia el día 1 de cada mes. Los minutos no usados no se acumulan.

<a id="eligibility-and-fair-use"></a>
### Requisitos y uso razonable

Para que el plan gratuito siga disponible para desarrolladores reales, CIsave aplica estas reglas:

- Tu cuenta necesita un **correo verificado** y una **cuenta de GitHub vinculada**.
- No se aceptan correos desechables, y los alias de correo (como `name+tag@`) cuentan como la misma dirección.
- **Una cuota gratuita por persona.** Crear cuentas u organizaciones de GitHub adicionales no genera minutos gratis extra: todas comparten una misma bolsa mensual.
- A las cuentas de GitHub muy nuevas y sin actividad se les puede pedir que agreguen una tarjeta antes de ejecutar jobs.
- En el plan gratuito: hasta **2 jobs simultáneos**, y los pull requests de forks públicos no aprobados no se ejecutan.
- La minería de criptomonedas, el spam y cualquier otro abuso están prohibidos y se detectan automáticamente; los jobs infractores se detienen y las cuentas pueden ser suspendidas.

Agregar un método de pago elimina los límites del plan gratuito.

## Agregar una tarjeta

Ve a **Facturación → Método de pago** y agrega una tarjeta (Stripe la procesa de forma segura; CIsave nunca guarda números de tarjeta). Con una tarjeta registrada:

- Puedes usar todos los tamaños de runner, incluidos los de 8–32 vCPU.
- El uso que supere la cuota gratuita se cobra automáticamente.
- Los jobs pueden durar hasta 6 horas.

## Almacenamiento y tráfico

- 100 GB de almacenamiento de caché gratis por organización; después, **$0.08 por GB-mes**.
- **$0 en tráfico**, siempre.

## Facturas y exportaciones

- Las facturas mensuales se envían por correo y están disponibles en **Facturación**.
- Descarga el uso detallado por job en CSV (**Facturación → Exportar CSV**).

## Límites de gasto y alertas

Define un límite de gasto mensual y umbrales de alerta en **Facturación → Límites**. Te avisaremos por correo a medida que te acerques al límite; cuando lo alcances, los nuevos jobs de pago se pausan hasta que lo aumentes. Sin facturas sorpresa.

## Enlaces para compartir

¿Tu equipo de finanzas necesita ver las cifras? Crea un **enlace de solo lectura** en **Facturación → Compartir**. Cualquiera con el enlace puede ver el resumen de facturación, pero no puede cambiar nada.

## Códigos de descuento

¿Tienes un código promocional? Canjéalo en **Facturación → Descuento**.

Consulta también: [Preguntas frecuentes](faq.md).
