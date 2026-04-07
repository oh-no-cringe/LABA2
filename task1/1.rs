fn iscyclicshift(s: &str, t: &str) -> bool {
    if s.len() != t.len() {
        return false;
    }
    if s.is_empty() {
        return true;
    }
    let doubled = format!("{}{}", s, s);
    doubled.contains(t)
}

fn main() {
    let examples = vec![
        ("waterbottle", "erbottlewat"),
        ("abc", "acb"),
        ("ngtu", "ngtu"),
    ];

    for (s, t) in examples {
        println!("{}", if iscyclicshift(s, t) { "Yes" } else { "No" });
    }
}
