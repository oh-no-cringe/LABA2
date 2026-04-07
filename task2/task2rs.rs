use std::collections::{HashMap, HashSet};

fn getlastcity(routes: &Vec<(String, String)>) -> String {
    let mut nextcity = HashMap::new();
    let mut allstartcities = HashSet::new();
    let mut allendcities = HashSet::new();

    for (from, to) in routes {
        if from == to {
            return "Ошибка".to_string();
        }
        nextcity.insert(from.clone(), to.clone());
        allstartcities.insert(from.clone());
        allendcities.insert(to.clone());
    }

    let mut start = String::new();
    for city in &allstartcities {
        if !allendcities.contains(city) {
            if !start.is_empty() {
                return "Ошибка".to_string();
            }
            start = city.clone();
        }
    }

    if start.is_empty() {
        return "Ошибка".to_string();
    }

    let mut visited = HashSet::new();
    let mut current = start;

    while let Some(next) = nextcity.get(&current) {
        if visited.contains(&current) {
            return "Ошибка".to_string();
        }
        visited.insert(current.clone());
        current = next.clone();
    }

    if visited.len() != routes.len() {
        return "Ошибка".to_string();
    }

    current
}

fn main() {
    let routes1 = vec![
        ("Лондон".to_string(), "Стамбул".to_string()),
        ("Новосибирск".to_string(), "Лондон".to_string()),
        ("Стамбул".to_string(), "Пекин".to_string()),
    ];
    println!("{}", getlastcity(&routes1));

    let routes2 = vec![
        ("Барнаул".to_string(), "Новосибирск".to_string()),
    ];
    println!("{}", getlastcity(&routes2));

    let routes3 = vec![
        ("Искитим".to_string(), "Искитим".to_string()),
    ];
    println!("{}", getlastcity(&routes3));

    let routes4 = vec![
        ("Москва".to_string(), "Норильск".to_string()),
        ("Норильск".to_string(), "Саратов".to_string()),
        ("Саратов".to_string(), "Москва".to_string()),
    ];
    println!("{}", getlastcity(&routes4));
}