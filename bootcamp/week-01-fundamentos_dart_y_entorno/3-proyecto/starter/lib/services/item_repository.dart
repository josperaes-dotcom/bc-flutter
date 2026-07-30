import '../models/item.dart';

// ============================================
// SERVICE: ItemRepository
// Simula una fuente de datos asíncrona (como sería una llamada a una API
// real desde semana 6 con Dio). Por ahora usa Future.delayed para simular
// la latencia de red sin depender de ningún servicio externo.
// ============================================
class ItemRepository {
  /// Obtiene la lista de elementos del dominio.
  ///
  /// TODO: Reemplaza los datos de ejemplo por elementos de TU dominio
  /// asignado. Mantén el `Future.delayed` — simula la latencia real que
  /// tendrás desde semana 6 al consumir una API de verdad.
  Future<List<Item>> fetchItems() {
    return Future.delayed(const Duration(milliseconds: 300), () {
      // TODO: Reemplaza esta lista de ejemplo por elementos de tu dominio.
      //
      // --- Implementación del aprendiz (Jose Luis Guerrero Mosquera) ---
      // Dominio: Universidad privada -> catálogo de cursos (courses).
      return <Item>[
        Item(
          id: 'course_001',
          name: 'Estructuras de Datos',
          createdAt: DateTime(2024, 1, 22),
          professor: 'Marcela Rojas Duarte',
          credits: 4,
          program: 'Ingeniería de Sistemas',
        ),
        Item(
          id: 'course_002',
          name: 'Contabilidad Financiera',
          createdAt: DateTime(2024, 2, 10),
          professor: 'Hernán Salazar Peña',
          credits: 3,
          program: 'Contaduría Pública',
        ),
        Item(
          id: 'course_003',
          name: 'Derecho Constitucional',
          createdAt: DateTime(2024, 3, 5),
          professor: 'Adriana Bustos Lemus',
          credits: 3,
          program: 'Derecho',
        ),
        Item(
          id: 'course_004',
          name: 'Bases de Datos',
          createdAt: DateTime(2024, 4, 18),
          professor: 'Camilo Andrés Rincón',
          credits: 4,
          program: 'Ingeniería de Sistemas',
        ),
      ];
    });
  }

  /// Busca un elemento por id. Retorna `null` si no existe — practica
  /// null safety consumiendo este método desde `main.dart`.
  ///
  /// TODO: Implementa la búsqueda sobre el resultado de fetchItems().
  Future<Item?> findById(String id) async {
    // TODO: usa fetchItems(), luego busca el elemento con ese id.
    // Pista: List.where + firstOrNull, o un for con early return.
    //
    // --- Implementación del aprendiz (Jose Luis Guerrero Mosquera) ---
    final items = await fetchItems();
    for (final item in items) {
      if (item.id == id) return item;
    }
    return null;
  }
}
