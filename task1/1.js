function iscyclicshift(s, t) {
    if (s.length !== t.length) return "No";
    if (s.length === 0) return "Yes";
    return (s + s).includes(t) ? "Yes" : "No";
}

console.log(iscyclicshift("waterbottle", "erbottlewat"));
console.log(iscyclicshift("abc", "acb"));
console.log(iscyclicshift("ngtu", "ngtu"));