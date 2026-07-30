# Semana 01 — Modelador de Dominio en Consola

**Aprendiz:** Jose Luis Guerrero Mosquera
**Ficha:** 3228970
**Repositorio:** https://github.com/josperaes-dotcom/bc-flutter
**Dominio asignado:** Universidad privada
**Entidades del dominio:** students, programs, courses, enrollments

## Descripción

Este proyecto de consola simula la carga asíncrona (`Future.delayed`) de un
catálogo de **cursos** (`courses`) de una universidad privada. La clase
genérica `Item` se adaptó para representar un curso, agregando los
siguientes campos:

| Campo       | Tipo     | Descripción                                              |
|-------------|----------|-----------------------------------------------------------|
| `professor` | `String` | Docente titular del curso                                  |
| `credits`   | `int`    | Número de créditos académicos del curso                    |
| `program`   | `String` | Programa académico al que pertenece el curso (ej. Derecho) |

Los campos `id`, `name` y `createdAt` se mantienen del starter original
(mixins `Identifiable` y `Timestamped`, sin modificar).

## Cómo ejecutar

```bash
dart pub get
dart run lib/main.dart
```

## Cómo validar con Docker

```bash
docker compose run --rm flutter flutter analyze
docker compose run --rm flutter flutter test
```

(o el equivalente `dart analyze` / `dart test` si el `docker-compose.yml`
del starter expone el servicio como `dart` en vez de `flutter`; revisar el
archivo antes de ejecutar).

## Checklist de entregables

- [x] `lib/models/item.dart` adaptado (professor, credits, program)
- [x] `lib/services/item_repository.dart` con 4 cursos de ejemplo + `findById` implementado
- [x] `lib/main.dart` con los 4 TODOs completados (fetch, lista vacía, impresión, búsqueda existente/inexistente)
- [x] `README.md` (este archivo) actualizado dentro de `starter/`
- [ ] Rama `week-01` creada y pusheada
- [ ] `git config --local` (no `--global`) con nombre y correo correctos
- [ ] Push verificado de forma independiente (codeload + api.github.com)
- [ ] Correo de entrega enviado con el asunto y formato exacto
