import '../mixins/identifiable.dart';
import '../mixins/timestamped.dart';

// ============================================
// MODEL: Item
// Entidad genérica que representa un elemento de tu dominio asignado.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Adapta esta clase a tu dominio asignado. Ejemplos:
// - Biblioteca: Book (title, author, isbn, available)
// - Farmacia: Medication (name, price, stock, category)
// - Gimnasio: Member (name, plan, startDate, active)
//
// Este archivo ya trae `id`, `name` y `createdAt` porque son comunes a
// cualquier dominio. Agrega los campos específicos de tu dominio.

class Item with Identifiable, Timestamped {
  @override
  final String id;
  final String name;
  @override
  final DateTime createdAt;

  // TODO: Agrega aquí las propiedades específicas de tu dominio.
  // Ejemplo (Biblioteca): final String author; final String isbn;
  // Ejemplo (Farmacia): final double price; final int stock;
  //
  // --- Implementación del aprendiz (Jose Luis Guerrero Mosquera) ---
  // Dominio asignado: Universidad privada.
  // `Item` representa un curso (course) del catálogo académico.
  final String professor; // docente titular del curso
  final int credits; // número de créditos académicos del curso
  final String program; // programa al que pertenece el curso, ej. "Ingeniería de Sistemas"

  const Item({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.professor,
    required this.credits,
    required this.program,
  });

  @override
  String toString() =>
      '#$shortId $name — Prof. $professor ($credits créditos) | Programa: $program';
}
