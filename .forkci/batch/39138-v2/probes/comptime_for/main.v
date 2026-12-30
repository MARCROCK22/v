fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

struct Item {
	a int
	b string
}

fn show[T](x T) {
	$for f in T.fields {
		y := x.$(f.name)
		println(f.name + ' ' + wrap(y).str())
		println(wrap(x.$(f.name)).str())
	}
}

fn main() {
	show(Item{1, 'c'})
}
