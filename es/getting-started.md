# Primeros pasos

Pasa de cero a tu primer job en CIsave en unos cinco minutos. Sin tarjeta de crédito.

## 1. Crea una cuenta

1. Abre https://cisave.com y haz clic en **Empezar gratis**.
2. Regístrate con **GitHub** (recomendado) o con correo y contraseña.
3. Si usaste tu correo, haz clic en el enlace del correo de verificación.

Para desbloquear los **1,500 minutos gratis al mes**, tu cuenta necesita un **correo verificado** y una **cuenta de GitHub vinculada**. Iniciar sesión con GitHub cumple ambos requisitos.

## 2. Instala la GitHub App de CIsave

En la consola (https://cisave.com/es/dashboard), abre **GitHub** y haz clic en **Instalar GitHub App**. Elige tu cuenta personal o una organización de GitHub, y selecciona todos los repositorios o solo los que quieras acelerar.

## 3. Cambia una línea

En cualquier workflow dentro de `.github/workflows/`, reemplaza el runner:

```yaml
jobs:
  build:
-   runs-on: ubuntu-latest
+   runs-on: cisave-4vcpu-ubuntu-2404
    steps:
      - uses: actions/checkout@v4
      - run: make test
```

Haz commit y push. Listo: tus pasos, acciones y secretos siguen funcionando igual.

## 4. Míralo en acción

Abre **Jobs** en la consola para ver la cola de jobs, los logs en vivo, la duración y el costo exacto de cada ejecución. Tu workflow también aparece como siempre en la pestaña **Actions** de GitHub.

## Siguientes pasos

- Elige el tamaño adecuado en [Runners](runners.md).
- Migra muchos repositorios a la vez con el [asistente de PR de migración](migration.md).
- Entiende cómo funcionan el plan gratuito y el uso adicional en [Facturación](billing.md).
