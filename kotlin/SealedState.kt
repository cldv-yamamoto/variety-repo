package demo.sealedstate

sealed interface UiState {
    data object Loading : UiState
    data class Success(val items: List<String>) : UiState
    data class Error(val message: String) : UiState
}

fun render(state: UiState): String = when (state) {
    UiState.Loading -> "読み込み中…"
    is UiState.Success -> state.items.joinToString(", ", prefix = "✔ ")
    is UiState.Error -> "✘ ${state.message}"
}

fun main() {
    listOf(UiState.Loading, UiState.Success(listOf("A", "B")), UiState.Error("通信失敗"))
        .forEach { println(render(it)) }
}
