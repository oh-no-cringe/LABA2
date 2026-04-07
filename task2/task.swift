import Foundation

func getLastCity(routes: [(from: String, to: String)]) -> String {
    var nextCity: [String: String] = [:]
    var allStartCities = Set<String>()
    var allEndCities = Set<String>()
    
    // записываем маршрут откуда куда
    for route in routes {
        let from = route.from
        let to = route.to
        
        //   Если город совпал ошибка
        if from == to {
            return "Ошибка"
        }
        
        nextCity[from] = to
        allStartCities.insert(from)
        allEndCities.insert(to)
    }
    
    // Находим стартовую точку
    var start: String? = nil
    for city in allStartCities {
        if !allEndCities.contains(city) {
            if start != nil {
                return "Ошибка"
            }
            start = city
        }
    }
    
    // ошибка если нет старт точки
    guard let startCity = start else {
        return "Ошибка"
    }
    
   
    var visited = Set<String>()
    var current = startCity
    
    while let next = nextCity[current] {
        if visited.contains(current) {
            return "Ошибка"
        }
        visited.insert(current)
        current = next
    }
    
    // проверяем что не пропустили город
    if visited.count != routes.count {
        return "Ошибка"
    }
    
    return current
}

let routes1: [(from: String, to: String)] = [
    (from: "Лондон", to: "Стамбул"),
    (from: "Новосибирск", to: "Лондон"),
    (from: "Стамбул", to: "Пекин")
]
print("Пример 1: \(getLastCity(routes: routes1))")


let routes2: [(from: String, to: String)] = [
    (from: "Барнаул", to: "Новосибирск")
]
print("Пример 2: \(getLastCity(routes: routes2))")


let routes3: [(from: String, to: String)] = [
    (from: "Искитим", to: "Искитим")
]
print("Пример 3: \(getLastCity(routes: routes3))")


let routes4: [(from: String, to: String)] = [
    (from: "Москва", to: "Норильск"),
    (from: "Норильск", to: "Саратов"),
    (from: "Саратов", to: "Москва")
]
print("Пример 4: \(getLastCity(routes: routes4))")
