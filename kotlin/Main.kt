package demo.cart

data class Item(val name: String, val price: Int, val qty: Int)

fun main() {
    val cart = listOf(Item("ノート", 300, 3), Item("ペン", 120, 5), Item("消しゴム", 80, 2))
    val total = cart.sumOf { it.price * it.qty }
    cart.sortedByDescending { it.price * it.qty }
        .forEach { println("%-6s %5d円".format(it.name, it.price * it.qty)) }
    println("合計: ${total}円")
}
