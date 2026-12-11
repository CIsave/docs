# Preguntas frecuentes

**¿Cuánto puedo ahorrar?**
Los runners de CIsave cuestan una fracción del precio de los runners alojados en GitHub, se facturan por segundo en lugar de redondear al minuto, y los runners ARM64 ahorran otro ~20%. Usa la calculadora de https://cisave.com o la skill `estimate_cost` de A2A ([A2A](a2a.md)) con tus propios números.

**¿Necesito una tarjeta de crédito para empezar?**
No. Verifica tu correo y vincula GitHub para obtener 1,500 minutos gratis cada mes. Consulta [Facturación](billing.md).

**¿Qué runners cubre el plan gratuito?**
Los runners de 1–4 vCPU. Los de 8 vCPU o más son de pago. Un minuto en 4 vCPU consume 2 minutos gratis.

**¿Tengo que reescribir mis workflows?**
No, solo cambia `runs-on:`. Consulta [Migración](migration.md).

**¿Hay runners de macOS o Windows?**
Por ahora no. Los runners de CIsave usan Ubuntu 24.04 en x86_64 y ARM64.

**¿Funciona `actions/cache`?**
Sí, y es más rápido en CIsave, con 100 GB gratis por organización. Consulta [Caché](caching.md).

**¿Hay cargos por tráfico o transferencia de datos?**
No. $0 en tráfico.

**¿Puedo usar Docker y contenedores de `services:`?**
Sí. Docker y BuildKit vienen preinstalados.

**¿Mi código está seguro?**
Cada job se ejecuta en una máquina nueva y aislada que se destruye al terminar. Consulta [Seguridad](security.md).

**¿Puedo fijar un presupuesto?**
Sí, con límites de gasto y alertas en **Facturación → Límites**.

**¿Cómo cancelo?**
Vuelve a poner tu `runs-on:` anterior y desinstala la GitHub App. Sin contratos ni ataduras.

**¿Los agentes de IA pueden usar CIsave?**
Sí, mediante el [protocolo A2A](a2a.md) o la [API REST](api.md).
