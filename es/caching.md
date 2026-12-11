# Caché

Las compilaciones más rápidas son las que no repiten el mismo trabajo dos veces. CIsave acelera los cachés que ya usas y te da espacio de sobra para ellos.

## Aceleración transparente de `actions/cache`

Sigue usando `actions/cache`, `actions/setup-node` con `cache: pnpm`, `Swatinem/rust-cache` y acciones similares. En los runners de CIsave, el guardado y la restauración del caché se sirven automáticamente desde el almacenamiento de caché de CIsave, junto a los runners: **sin cambiar tus workflows**.

```yaml
- uses: actions/cache@v4
  with:
    path: ~/.cache/go-build
    key: go-${{ runner.os }}-${{ hashFiles('**/go.sum') }}
```

Qué puedes esperar: restauraciones más rápidas de cachés grandes de dependencias y compilación, y sin el tope de 10 GB por repositorio estorbándote.

## 100 GB gratis por organización

- Cada organización (personal u organización de GitHub) recibe **100 GB de almacenamiento de caché gratis**.
- Por encima de eso, el almacenamiento cuesta **$0.08 por GB-mes**, según el uso real.
- **$0 en tráfico**: restaurar cachés nunca te genera cargos de transferencia.

## Deduplicación

El contenido idéntico se guarda una sola vez. Si muchas ramas o jobs guardan el mismo árbol de dependencias, solo cuenta una vez en tu almacenamiento.

## Retención

Los cachés que llevan tiempo sin usarse se limpian automáticamente, para que las ramas abandonadas no se coman tu cuota. Puedes revisar el uso y ajustar la política de retención en **Almacenamiento** dentro de la consola (o con `PUT /api/v1/orgs/{orgID}/storage/policy`, consulta [API REST](api.md)).

## Cachés de compilador

Los runners incluyen `sccache`. Combínalo con `actions/cache` para acelerar mucho las compilaciones de Rust y C/C++:

```yaml
env:
  RUSTC_WRAPPER: sccache
  SCCACHE_DIR: ~/.cache/sccache
```

Consulta también [Facturación](billing.md) para ver cómo se cobra el almacenamiento.
