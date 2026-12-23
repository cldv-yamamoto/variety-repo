@main def collections(): Unit =
  val words = List("apple", "banana", "avocado", "blueberry", "cherry")
  val grouped = words.groupBy(_.head).view.mapValues(_.map(_.length).sum).toMap
  grouped.toSeq.sortBy(_._1).foreach { case (k, v) => println(s"$k -> $v") }

  val primes = LazyList.from(2).filter(n => (2 to math.sqrt(n).toInt).forall(n % _ != 0))
  println(primes.take(10).toList)
