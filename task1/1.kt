fun iscyclicshift(s: String, t: String): String {
    return if (s.length != t.length) "No"
    else if (s.isEmpty()) "Yes"
    else if ((s + s).contains(t)) "Yes"
    else "No"
}

fun main() {
    println(iscyclicshift("waterbottle", "erbottlewat"))
    println(iscyclicshift("abc", "acb"))
    println(iscyclicshift("ngtu", "ngtu"))
}