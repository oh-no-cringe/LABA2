
def getlastcity(routes):
    nextcity = {}  
    allstartcities = set()  
    allendcities = set()  
    
    for from_city, to_city in routes:
        
        if from_city == to_city:
            return "Ошибка"
        
        nextcity[from_city] = to_city 
        allstartcities.add(from_city)  #  список отправлений
        allendcities.add(to_city)  #  список прибытий
    
    start = ""  # стартовый город
    for city in allstartcities:
       
        if city not in allendcities:
            
            if start:
                return "Ошибка"  
            start = city 
    
    if not start:
        return "Ошибка"
       
    visited = set()  
    current = start  
    
    while current in nextcity:  
        # если уже были тут то круг замкнулся
        if current in visited:
            return "Ошибка" 
        visited.add(current)  
        current = nextcity[current] 
    
    if len(visited) != len(routes):
        return "Ошибка"  
    
    return current  

routes1 = [
    ("Лондон", "Стамбул"),
    ("Новосибирск", "Лондон"),
    ("Стамбул", "Пекин")
]
print(getlastcity(routes1))

routes2 = [
    ("Барнаул", "Новосибирск")
]
print(getlastcity(routes2))

routes3 = [
    ("Искитим", "Искитим")
]
print(getlastcity(routes3))

routes4 = [
    ("Москва", "Норильск"),
    ("Норильск", "Саратов"),
    ("Саратов", "Москва")
]
print(getlastcity(routes4))