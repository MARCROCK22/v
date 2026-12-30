struct Hold {
	items []string
}

fn same[T](x T) T {
	return x
}

fn main() {
	h := Hold{
		items: ['a', 'b', 'c']
	}
	println(same(h).items[0..2].join('-'))
}
