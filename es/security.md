# Seguridad

Tu código y tus secretos merecen una máquina limpia cada vez.

## Runners efímeros de un solo uso

- Cada job recibe una **máquina completamente nueva** que arranca desde una imagen limpia.
- Cuando el job termina, la máquina se **destruye**. Nada (archivos, credenciales, capas de Docker, procesos) pasa al siguiente job.
- Ninguna máquina se comparte jamás entre jobs, repositorios o clientes.

## Aislamiento

- Cada runner es una máquina virtual aislada con su propio kernel, disco y pila de red, no un contenedor compartido.
- Los runners registrados para tu organización solo toman jobs de tu organización.

## Secretos

- GitHub entrega los secretos de GitHub Actions al runner al momento de ejecutar el job, exactamente igual que en los runners alojados en GitHub. CIsave no guarda los secretos de tus repositorios.
- El runner de Actions enmascara los secretos en los logs, como siempre.
- Usa el OIDC de GitHub (`id-token: write`) para desplegar en la nube en lugar de claves de larga duración; funciona en los runners de CIsave.

## Datos de caché

Los cachés están limitados a tu organización y solo tus jobs pueden leerlos. Consulta [Caché](caching.md).

## Cuentas y acceso a la API

- Inicia sesión con GitHub OAuth; CIsave solo pide los permisos que necesita.
- Los tokens de API se pueden revocar al instante en **Configuración → Tokens de API**.
- Stripe gestiona los datos de las tarjetas, que nunca pasan por los servidores de CIsave.
- Las acciones importantes de la cuenta quedan registradas en el **Registro de auditoría**.

## Prevención de abusos

La detección automática detiene la minería de criptomonedas y otros abusos, lo que mantiene la plataforma rápida y fiable para todos. Consulta [Facturación → Requisitos y uso razonable](billing.md#eligibility-and-fair-use).

## Reportar una vulnerabilidad

Escríbenos a security@cisave.com. Respondemos rápido y agradecemos la divulgación responsable.
