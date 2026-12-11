# Solución de problemas

## Mi job se queda en "Waiting for a runner to pick up this job"

- Comprueba que la etiqueta esté escrita exactamente como en [Runners](runners.md) (por ejemplo, `cisave-4vcpu-ubuntu-2404`).
- Asegúrate de que la GitHub App de CIsave esté instalada en ese repositorio (**Consola → GitHub**).
- En el plan gratuito se ejecutan como máximo 2 jobs a la vez; los demás esperan en la cola.
- Revisa la página **Jobs** de la consola: ahí se indica por qué no se admitió un job.

## "Plan gratuito no disponible" / job rechazado

- Verifica tu correo y vincula tu cuenta de GitHub.
- Los runners de 8 vCPU o más requieren un método de pago.
- Puede que ya hayas usado los 1,500 minutos gratis de este mes: revisa **Facturación**.
- Los pull requests de forks públicos no aprobados no se ejecutan en el plan gratuito.
- Las cuentas de GitHub nuevas y sin actividad pueden tener que agregar una tarjeta.

## El job se detuvo de forma inesperada

- Los jobs del plan gratuito tienen límites de tiempo más cortos; con tarjeta, pueden durar hasta 6 horas. Define `timeout-minutes:` explícitamente.
- ¿Sin memoria? Elige un tamaño con más RAM (por ejemplo, `cisave-4vcpu-ubuntu-2404` tiene 16 GB).
- Los jobs que parecen minería de criptomonedas se detienen automáticamente.
- Puede que hayas alcanzado tu límite de gasto mensual: consulta **Facturación → Límites**.

## Comando no encontrado

La imagen incluye las toolchains más comunes ([lista](runners.md#preinstalled-toolchains)). Para cualquier otra cosa, usa la acción `actions/setup-*` correspondiente o `sudo apt-get install`.

## Errores de arquitectura en ARM64

`exec format error` significa que hay un binario x86_64 en un runner ARM64. Descarga la versión `arm64`/`aarch64` o usa una etiqueta x86_64 para ese job.

## Fallos de caché

- Las claves de caché deben coincidir exactamente; imprime `hashFiles(...)` para depurar.
- Los cachés que llevan mucho tiempo sin usarse se eliminan según la política de retención. Consulta [Caché](caching.md).

## La API devuelve 401 / 403

- 401: falta el token, está mal escrito o fue revocado; crea uno nuevo en **Configuración → Tokens de API**.
- 403: el token pertenece a otra organización.

## ¿Sigues atascado?

Escribe a support@cisave.com con el ID del job que aparece en la página **Jobs**.
