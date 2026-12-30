fn same[T](x T) T {
	return x
}

struct T {
	items []string
}

fn make_t() T {
	return T{
		items: ['a', 'b']
	}
}

fn main() {
	println(make_t().items[7] or { 'none' })
	println(make_t().items[0..1].join('-'))
	println(same(1))
}
