package demo.coroutines

import kotlinx.coroutines.*

fun main() = runBlocking {
    val jobs = (1..3).map { id ->
        async {
            delay(100L * id)
            "coroutine $id finished"
        }
    }
    jobs.awaitAll().forEach(::println)
}
