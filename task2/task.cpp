#include <iostream>
#include <vector>
#include <string>
#include <unordered_map>
#include <unordered_set>

using namespace std;

string getlastcity(const vector<pair<string, string>>& routes) {
    unordered_map<string, string> nextcity; 
    unordered_set<string> allstartcities; 
    unordered_set<string> allendcities;   
 
    for (const auto& route : routes) {
        string from = route.first; 
        string to = route.second; 
        
        if (from == to) {
            return "Ошибка";
        }
        
        nextcity[from] = to;
        allstartcities.insert(from); 
        allendcities.insert(to); 
    }
    
    string start; 
    for (const auto& city : allstartcities) {
        // если город не встречается как пункт назначения
        if (allendcities.find(city) == allendcities.end()) {
           
            if (!start.empty()) {
                return "Ошибка"; 
            }
            start = city; 
        }
    }
      
    if (start.empty()) {
        return "Ошибка";
    }
    
    // а теперь идем по цепочке
    unordered_set<string> visited; // где уже были
    string current = start; // где щас
    
    while (nextcity.find(current) != nextcity.end()) { 
        // если уже были тут то круг замкнулся
        if (visited.find(current) != visited.end()) {
            return "Ошибка"; 
        }
        visited.insert(current); 
        current = nextcity[current]; 
    }
    
    // проверка что все маршруты прошли
    if (visited.size() != routes.size()) {
        return "Ошибка"; 
    }
    
    return current; 
}

int main() {
   
    vector<pair<string, string>> routes1 = {
        {"Лондон", "Стамбул"},
        {"Новосибирск", "Лондон"},
        {"Стамбул", "Пекин"}
    };
    cout << getlastcity(routes1) << endl;
    
  
    vector<pair<string, string>> routes2 = {
        {"Барнаул", "Новосибирск"}
    };
    cout << getlastcity(routes2) << endl;
    
    
    vector<pair<string, string>> routes3 = {
        {"Искитим", "Искитим"}
    };
    cout << getlastcity(routes3) << endl;
    
   
    vector<pair<string, string>> routes4 = {
        {"Москва", "Норильск"},
        {"Норильск", "Саратов"},
        {"Саратов", "Москва"}
    };
    cout << getlastcity(routes4) << endl;
    
    return 0; 
}