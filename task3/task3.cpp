#include <iostream>
#include <vector>
#include <cmath>

using namespace std;

int countEvenDigits(int num) {
    if (num < 10 && num >= 0) {
        return -1; // специальное значение для цифр
    }
    
    int count = 0;
    num = abs(num); // на случай отрицательных чисел
    
    while (num > 0) {
        int digit = num % 10;
        if (digit % 2 == 0) {
            count++;
        }
        num /= 10;
    }
    
    return count;
}

int main() {
    int N;
    cout << "Введите количество чисел N: ";
    cin >> N;
    
    vector<int> numbers(N);
    cout << "Введите " << N << " чисел через пробел: ";
    for (int i = 0; i < N; i++) {
        cin >> numbers[i];
    }
    
    cout << "Результат: ";
    for (int i = 0; i < N; i++) {
        int result = countEvenDigits(numbers[i]);
        if (result == -1) {
            cout << "-";
        } else {
            cout << result;
        }
        
        if (i < N - 1) {
            cout << " ";
        }
    }
    cout << endl;
    
    return 0;
}