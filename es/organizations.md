# Organizaciones

Todo en CIsave (runners, jobs, almacenamiento de caché, facturación) pertenece a una **organización**.

## Cuenta personal vs. organización de GitHub

| | Personal | Organización de GitHub |
|---|---|---|
| Se crea | Automáticamente al registrarte | Al instalar la GitHub App de CIsave en una organización de GitHub |
| Repositorios | Tus repositorios personales | Los repositorios de la organización |
| Facturación | La tuya | Compartida por la organización |
| Almacenamiento de caché | 100 GB gratis | 100 GB gratis |

Cambia de organización con el selector de organizaciones en la parte superior de la consola.

## Iniciar sesión con GitHub

Haz clic en **Continuar con GitHub** en la página de inicio de sesión. CIsave usa GitHub OAuth y solo pide los permisos necesarios para identificarte y listar las organizaciones a las que perteneces. Iniciar sesión con GitHub también verifica tu correo para el [plan gratuito](billing.md).

## Conectar una organización de GitHub

1. En la consola, abre **GitHub → Instalar GitHub App**.
2. Elige la organización de GitHub (necesitas ser owner o pedirle a uno que lo apruebe).
3. Selecciona los repositorios.

A partir de ese momento, los jobs de esos repositorios que usen una etiqueta `cisave-*` se ejecutan en CIsave y se facturan a esa organización.

## Miembros

Los miembros de la organización de GitHub que inicien sesión en CIsave pueden ver los jobs y el uso de la organización. Los owners gestionan la facturación, los tokens de API y la configuración. Todas las acciones importantes quedan registradas en el **Registro de auditoría**.

## Minutos gratis y varias organizaciones

La cuota gratuita es por persona, no por organización: la cuenta personal y las organizaciones de GitHub creadas por la misma persona comparten una única bolsa mensual. Consulta [Facturación](billing.md).
