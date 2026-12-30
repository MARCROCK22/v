fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn id[T](x T) T {
	return x
}

struct Item {
	n int
}

fn (i Item) name() string {
	return 'item${i.n}'
}

fn run[T](o ?[]T) {
	if o != none {
		println(o[0].name())
		println(id(o[0]).name())
	}
}

fn main() {
	run(?[]Item([Item{1}]))
}
