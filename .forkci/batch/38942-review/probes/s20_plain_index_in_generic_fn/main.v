struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

fn pick[T](x T, i int) string {
	return x[i].str()
}

fn main() {
	println(pick([7, 8], 1))
	println(pick({
		1: 'b'
	}, 1))
	println(pick(Items{[5, 6]}, 1))
}
