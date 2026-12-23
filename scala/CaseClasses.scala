enum Expr:
  case Num(n: Double)
  case Add(l: Expr, r: Expr)
  case Mul(l: Expr, r: Expr)
  case Neg(e: Expr)

import Expr.*

def eval(e: Expr): Double = e match
  case Num(n)    => n
  case Add(l, r) => eval(l) + eval(r)
  case Mul(l, r) => eval(l) * eval(r)
  case Neg(e)    => -eval(e)

@main def run(): Unit =
  val expr = Add(Num(2), Mul(Num(3), Neg(Num(4))))
  println(s"結果 = ${eval(expr)}")
