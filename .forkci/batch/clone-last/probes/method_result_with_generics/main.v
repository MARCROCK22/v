struct Shop {
	items []string
}

fn (s Shop) list() []string {
	return s.items
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(same(1))
	println(Shop{['a', 'b']}.list().clone().last())
}
