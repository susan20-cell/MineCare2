# MineCare — Sistema adaptativo de mantenimiento minero

Prototipo académico de escritorio para registrar maquinaria minera y priorizar inspecciones de mantenimiento mediante estrategias intercambiables implementadas en Java y Scala. **Todos los datos son simulados**: no se conecta a equipos reales ni sustituye procedimientos de seguridad o mantenimiento certificados.

## Tecnologías
- Java 21 LTS
- Scala 3.3.3
- Maven multi-módulo
- SQLite + JDBC
- Jackson para configuración JSON
- Reflection para cargar plugins
- JUnit 5
- Java Swing para interfaz de escritorio

## Requisitos previos
Instala un JDK 21. Los scripts `mvnw` y `mvnw.cmd` usan Maven 3.9.9 si ya está instalado o lo descargan automáticamente si no lo está. La primera compilación requiere conexión a Internet para descargar Maven y las dependencias.

## Ejecutar en Windows
```powershell
mvnw.cmd -U clean verify
mvnw.cmd -pl launcher -am install
mvnw.cmd -pl launcher exec:java
```

## Ejecutar en Linux/macOS
```bash
./mvnw -U clean verify
./mvnw -pl launcher -am install
./mvnw -pl launcher exec:java
```

Ejecuta los comandos desde la carpeta raíz del proyecto, donde está el `pom.xml` principal. La aplicación crea `data/minecare.db` automáticamente y carga tres equipos de demostración la primera vez. Selecciona un equipo y pulsa **Evaluar estrategia**. Usa **Registrar equipo** para añadir maquinaria y **Eliminar seleccionado** para borrarla.

## Arquitectura
| Módulo | Responsabilidad |
|---|---|
| `domain` | Entidades, herencia, composición y reglas de dominio |
| `plugin-api` | Contrato común Java de estrategias y métricas |
| `plugins-java` | Estrategias preventiva y crítica |
| `plugins-scala` | Estrategia combinada Scala |
| `adaptive-core` | Reglas adaptativas y carga por Reflection |
| `persistence` | SQLite, JDBC y repositorios |
| `launcher` | Interfaz Swing y punto de entrada |

## Reglas adaptativas
1. Si existe al menos una falla crítica o criticidad `CRITICAL`, se selecciona `critical`.
2. Si las horas desde el último mantenimiento son >= 200, se selecciona `preventive`.
3. En los demás casos se selecciona `predictive` (Scala).

La regla crítica tiene precedencia sobre la preventiva. Los umbrales y puntuaciones son **parámetros demostrativos** y no recomendaciones técnicas para maquinaria real.

## Tres escenarios de demostración
- `MC-001`: camión, 80 horas desde servicio, criticidad baja → estrategia Scala.
- `EX-002`: excavadora, 280 horas desde servicio, criticidad media → preventiva Java.
- `MC-003`: camión con criticidad crítica y falla crítica simulada → crítica Java.

## Modelo de riesgo Scala
Ponderación ilustrativa: horas 35 %, criticidad 25 %, fallas 25 % y utilización 15 %. La puntuación se limita al intervalo 0–100. No es un modelo entrenado ni predictivo industrial certificado.

## GitHub
1. Crea un repositorio vacío llamado `MineCare`.
2. Descomprime este proyecto y abre una terminal en la carpeta que contiene el `pom.xml` principal.
3. Ejecuta:
```bash
git init
git add .
git commit -m "feat: implementa sistema adaptativo MineCare"
git branch -M main
git remote add origin https://github.com/TU-USUARIO/MineCare.git
git push -u origin main
```
Reemplaza `TU-USUARIO` por tu usuario real de GitHub. No subas contraseñas, tokens ni bases de datos con datos reales.

## Estructura
```text
MineCare/
├── domain/
├── plugin-api/
├── plugins-java/
├── plugins-scala/
├── adaptive-core/
├── persistence/
├── launcher/
├── config/plugins.json
├── db/schema.sql
├── docs/
├── .github/
└── pom.xml
```

## Verificación técnica de esta versión
- Se corrigieron las cadenas de texto multilínea de `MineCareApplication.java` que impedían compilar el módulo `launcher`.
- Se declaró la dependencia de `adaptive-core` en `persistence`, necesaria para el tipo `AdaptiveEngine.Decision`.
- Se verificó la compilación de los fuentes Java con `javac --release 21` y la sintaxis XML de los ocho archivos Maven.
- La compilación Maven integral y la ejecución real de Scala/JUnit deben confirmarse en un equipo con conexión a Internet, porque este entorno no pudo descargar Maven ni sus dependencias.

## Limitaciones conocidas de esta entrega
- El prototipo persiste equipos y decisiones adaptativas. La administración completa de solicitudes, fallas y mantenimiento histórico es una ampliación pendiente.
- Las métricas son simuladas a partir de datos introducidos; no se leen sensores.
- El registro de fallas críticas se muestra en el escenario inicial; el formulario de alta no incorpora todavía la gestión completa de fallas.
- Ejecuta `mvn clean verify` en tu equipo antes de entregar y conserva el resultado real de pruebas.
