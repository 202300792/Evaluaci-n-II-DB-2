# Redis - ConnectU

Este módulo gestiona los datos temporales de la red social universitaria ConnectU.

## Archivos

- **commands.txt:** Inserta sesiones, favoritos y recomendaciones.
- **test_session.txt:** Permite verificar que los datos se almacenaron correctamente.

## Ejecución

1. Accede al contenedor de Redis:
   ```bash
   docker exec -it redis-connectu redis-cli
