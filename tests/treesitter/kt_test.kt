package demo

import kotlin.math.max

typealias Handler = (String) -> Unit

const val TOP_CONST = 1
val topLevel = "x"

fun topFun(a: Int): Int = a

fun String.ext(): Int = length

interface Shape {
    val area: Double
    fun draw()
}

enum class Color(val rgb: Int) {
    RED(0xff0000),
    GREEN(0x00ff00);

    fun hex() = rgb.toString(16)
}

sealed class Result {
    data class Ok(val value: Int) : Result()
    object Err : Result()
}

object Singleton {
    val name = "s"
    fun hello() {}
}

class Person(val name: String, var age: Int) : Shape {
    override val area: Double = 0.0
    private var counter = 0
    lateinit var late: String
    val computed: Int
        get() = counter

    init {
        counter = 1
    }

    constructor(name: String) : this(name, 0)

    override fun draw() {
        fun local() {}
        val lambda = { x: Int -> x }
    }

    companion object {
        const val MAX = 10
        fun create() = Person("a")
    }

    inner class Inner {
        fun innerFun() {}
    }
}

annotation class Marker

fun <T> generic(x: T): T = x

suspend fun susp() {}
