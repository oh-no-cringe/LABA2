use std::io;

fn print_result(nums: Vec<String>) {
    let mut first = true;
    for num in &nums {
        if !first {
            print!(" ");
        }
        first = false;
        
        if num.len() == 1 {
            print!("-");
        } else {
            let mut cnt = 0;
            for c in num.chars() {
                let digit = c.to_digit(10).unwrap();
                if digit % 2 == 0 {
                    cnt += 1;
                }
            }
            print!("{}", cnt);
        }
    }
    println!();
}

fn main() {
    println!("Введите количество чисел: ");
    
    let mut input = String::new();
    io::stdin().read_line(&mut input).expect("Ошибка ввода");
    let n: usize = input.trim().parse().expect("Введите число");
    
    println!("Введите {} чисел через пробел: ", n);
    
    let mut input = String::new();
    io::stdin().read_line(&mut input).expect("Ошибка ввода");
    
    let nums: Vec<String> = input
        .trim()
        .split_whitespace()
        .map(String::from)
        .collect();
    
    if nums.len() != n {
        println!("Ошибка: введено неверное количество чисел");
        return;
    }
    
    print_result(nums);
}