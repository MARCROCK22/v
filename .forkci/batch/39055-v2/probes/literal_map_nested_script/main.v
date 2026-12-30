struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 4}.value
}
items := map[string]map[string]Item{}
println(items['a']['b'].size)
