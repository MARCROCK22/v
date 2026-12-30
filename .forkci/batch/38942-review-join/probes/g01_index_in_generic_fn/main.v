struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

fn first[T](x T) int {
	return x[0]
}

fn main() {
	println(first(Items{[1, 2]}))
}
