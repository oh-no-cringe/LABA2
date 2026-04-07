import java.util.Scanner;

public class task {
    
    public static void printResult(String[] nums) {
        boolean first = true;
        for (String num : nums) {
            if (!first) {
                System.out.print(" ");
            }
            first = false;
            
            if (num.length() == 1) {
                System.out.print("-");
            } else {
                int cnt = 0;
                for (char c : num.toCharArray()) {
                    int digit = c - '0';
                    if (digit % 2 == 0) {
                        cnt++;
                    }
                }
                System.out.print(cnt);
            }
        }
        System.out.println();
    }
    
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        System.out.print("Введите количество чисел: ");
        int n = scanner.nextInt();
        
        System.out.print("Введите " + n + " чисел через пробел: ");
        String[] nums = new String[n];
        for (int i = 0; i < n; i++) {
            nums[i] = scanner.next();
        }
        
        printResult(nums);
        
        scanner.close();
    }
}