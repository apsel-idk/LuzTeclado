import Foundation

// 1. Cargar el framework privado
let ruta = "/System/Library/PrivateFrameworks/CoreBrightness.framework"
guard let framework = Bundle(path: ruta), framework.load() else {
    print("No se pudo cargar CoreBrightness")
    exit(1)
}

// 2. Crear el cliente
guard let clase = NSClassFromString("KeyboardBrightnessClient") as? NSObject.Type else {
    print("No existe KeyboardBrightnessClient")
    exit(1)
}
let cliente = clase.init()

// 3. Obtener el ID del teclado
let pedirIDs = NSSelectorFromString("copyKeyboardBacklightIDs")
guard cliente.responds(to: pedirIDs),
      let ids = cliente.perform(pedirIDs)?.takeRetainedValue() as? [NSNumber],
      let id = ids.first?.uint64Value else {
    print("No se pudo obtener el teclado")
    exit(1)
}

// 4. Leer el porcentaje que escribes al ejecutar: ./luzteclado 100
guard CommandLine.arguments.count == 2,
      let porcentaje = Float(CommandLine.arguments[1]),
      (0...100).contains(porcentaje) else {
    print("Uso: ./luzteclado <0-100>")
    exit(1)
}

// 5. Llamar al método que cambia el brillo
typealias FuncionBrillo = @convention(c) (AnyObject, Selector, Float, Int32, Bool, UInt64) -> Bool

let selector = NSSelectorFromString("setBrightness:fadeSpeed:commit:forKeyboard:")
guard let metodo = class_getInstanceMethod(type(of: cliente), selector) else {
    print("Este macOS no tiene ese método")
    exit(1)
}
let funcion = unsafeBitCast(method_getImplementation(metodo), to: FuncionBrillo.self)

let resultado = funcion(cliente, selector, porcentaje / 100, 0, true, id)
print("Brillo \(porcentaje)% -> resultado: \(resultado)")