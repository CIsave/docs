# Migración de tus workflows

Pasarte a CIsave es cambiar `runs-on:`. Nada más en tu workflow necesita cambiar.

## El cambio de una línea

```yaml
# Before
runs-on: ubuntu-latest

# After (x86_64, 4 vCPU)
runs-on: cisave-4vcpu-ubuntu-2404

# Or ARM64 for an extra ~10% savings
runs-on: cisave-4vcpu-arm64-ubuntu-2404
```

Consulta todas las etiquetas en [Runners](runners.md).

## Compilaciones con matriz

Prueba en ambas arquitecturas en paralelo:

```yaml
jobs:
  test:
    strategy:
      matrix:
        runner:
          - cisave-4vcpu-ubuntu-2404
          - cisave-4vcpu-arm64-ubuntu-2404
    runs-on: ${{ matrix.runner }}
    steps:
      - uses: actions/checkout@v4
      - run: go test ./...
```

O convierte el tamaño del runner en una dimensión de la matriz para encontrar el mejor equilibrio entre velocidad y costo.

## Asistente de PR de migración (un clic)

¿No quieres editar archivos a mano? En la consola, ve a **GitHub → Migrar workflows**:

1. Elige un repositorio.
2. Vista previa: CIsave analiza `.github/workflows/` y muestra cada línea `runs-on: ubuntu-*` con la etiqueta de CIsave sugerida y el ahorro mensual estimado.
3. Ajusta las etiquetas si quieres y haz clic en **Crear pull request**.

CIsave abre un pull request en tu repositorio. Revísalo, deja que el CI corra en CIsave y haz merge.

## Consejos para una adopción gradual

- Empieza con un workflow muy activo (pruebas en cada push) para ver el ahorro rápido.
- Mantén en los runners alojados en GitHub los jobs que necesiten macOS o Windows: los runners de CIsave usan Ubuntu 24.04.
- Los jobs con contenedores de `services:` y las compilaciones de Docker funcionan sin configuración adicional.

## Cómo volver atrás

Vuelve a poner `runs-on:` en `ubuntu-latest`. Sin ataduras.
