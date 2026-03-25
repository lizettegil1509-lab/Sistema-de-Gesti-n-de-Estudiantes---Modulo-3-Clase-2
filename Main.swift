// ======================== CLASES ========================
class Estudiante {
    var identificacion: String
    var nombre: String
    var apellido: String
    var edad: Int
    var materias: Set<String>
    var calificaciones: [String: Double]  // Diccionario: materia -> calificación
    
    init(id: String, nombre: String, apellido: String, edad: Int) {
        self.identificacion = id
        self.nombre = nombre
        self.apellido = apellido
        self.edad = edad
        self.materias = Set<String>()
        self.calificaciones = [String: Double]()
    }
    
    func promedio() -> Double {
        if calificaciones.isEmpty {
            return 0.0
        }
        var suma: Double = 0
        for nota in calificaciones.values {
            suma += nota
        }
        return suma / Double(calificaciones.count)
    }
    
    func mostrarInformacion() {
        print("ID: \(identificacion) | Nombre: \(nombre) \(apellido) | Edad: \(edad)")
        if materias.isEmpty {
            print("Materias: Ninguna asignada")
        } else {
            print("Materias: \(Array(materias).joined(separator: ", "))")
        }
        if calificaciones.isEmpty {
            print("Calificaciones: Ninguna registrada")
        } else {
            print("Calificaciones:")
            for (materia, nota) in calificaciones {
                print("  \(materia): \(nota)")
            }
            print("Promedio: \(promedio())")
        }
    }
}

// ======================== VARIABLES ========================
var listaEstudiantes: [Estudiante] = []

// ======================== FUNCIONES ========================
func registrarEstudiante() {
    print("Ingrese la identificación del estudiante (Solo Letras y Numeros):")
    guard let id = readLine(), !id.isEmpty else {
        print("Identificación inválida")
        return
    }
    
    // Validar duplicado
    for est in listaEstudiantes {
        if est.identificacion == id {
            print("Ya existe un estudiante con esa identificación")
            return
        }
    }
    
    print("Ingrese el nombre del estudiante:")
    guard let nombre = readLine(), !nombre.isEmpty else {
        print("Nombre inválido")
        return
    }
    
    print("Ingrese el apellido del estudiante:")
    guard let apellido = readLine(), !apellido.isEmpty else {
        print("Apellido inválido")
        return
    }
    
    print("Ingrese la edad del estudiante:")
    guard let entradaEdad = readLine(), let edad = Int(entradaEdad), edad > 0 else {
        print("Edad inválida")
        return
    }
    
    let nuevo = Estudiante(id: id, nombre: nombre, apellido: apellido, edad: edad)
    listaEstudiantes.append(nuevo)
    print("Estudiante registrado correctamente")
}

func buscarEstudiantePorID() -> Estudiante? {
    print("Ingrese la identificación del estudiante:")
    guard let id = readLine(), !id.isEmpty else {
        print("ID inválida")
        return nil
    }
    
    for est in listaEstudiantes {
        if est.identificacion == id {
            return est
        }
    }
    print("Estudiante no encontrado")
    return nil
}

func asignarMateria() {
    guard let estudiante = buscarEstudiantePorID() else { return }
    
    print("Ingrese el nombre de la materia a asignar:")
    guard let materia = readLine(), !materia.isEmpty else {
        print("Materia inválida")
        return
    }
    
    estudiante.materias.insert(materia)
    print("Materia asignada correctamente")
}

func registrarCalificacion() {
    guard let estudiante = buscarEstudiantePorID() else { return }
    
    if estudiante.materias.isEmpty {
        print("El estudiante no tiene materias asignadas")
        return
    }
    
    print("Materias asignadas: \(Array(estudiante.materias).joined(separator: ", "))")
    print("Ingrese la materia para registrar la calificación:")
    guard let materia = readLine(), estudiante.materias.contains(materia) else {
        print("Materia inválida o no asignada")
        return
    }
    
    print("Ingrese la calificación (0 a 100):")
    guard let entradaNota = readLine(), let nota = Double(entradaNota), nota >= 0, nota <= 100 else {
        print("Calificación inválida")
        return
    }
    
    estudiante.calificaciones[materia] = nota
    print("Calificación registrada correctamente")
}

func calcularPromedio() {
    guard let estudiante = buscarEstudiantePorID() else { return }
    
    let prom = estudiante.promedio()
    if prom == 0.0 {
        print("No hay calificaciones registradas")
    } else {
        print("Promedio de \(estudiante.nombre) \(estudiante.apellido): \(prom)")
    }
}

func mostrarInformacionEstudiante() {
    guard let estudiante = buscarEstudiantePorID() else { return }
    estudiante.mostrarInformacion()
}

// ======================== MENÚ PRINCIPAL ========================
menuLoop: while true {
    print("\nSeleccione una opción:")
    print("1. Registrar estudiantes")
    print("2. Asignar materias")
    print("3. Registrar calificaciones")
    print("4. Calcular promedio")
    print("5. Mostrar información del estudiante")
    print("6. Salir")
    
    if let opcion = readLine() {
        switch opcion {
        case "1":
            registrarEstudiante()
        case "2":
            asignarMateria()
        case "3":
            registrarCalificacion()
        case "4":
            calcularPromedio()
        case "5":
            mostrarInformacionEstudiante()
        case "6":
            print("Saliendo del sistema...")
            break menuLoop  // Esto reemplaza exit(0)
        default:
            print("Opción inválida, intente nuevamente")
        }
    }
}