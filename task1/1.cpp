#include <iostream>
#include <string>

using namespace std;


bool iscyclicshift(const string& s, const string& t) {
    
    if (s.length() != t.length()) {
        return false;
    }

    if (s.empty()) {
        return true;
    }
   
    string doubled = s + s;
    return doubled.find(t) != string::npos;
}

int main() {
    string s, t;
  
    s = "waterbottle";
    t = "erbottlewat";
    cout << (iscyclicshift(s, t) ? "Yes" : "No") << endl;

    s = "abc";
    t = "acb";
    cout << (iscyclicshift(s, t) ? "Yes" : "No") << endl;  
  
    s = "ngtu";
    t = "ngtu";
    cout << (iscyclicshift(s, t) ? "Yes" : "No") << endl;

    return 0;
}