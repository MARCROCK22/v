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
	n    int
	list []string
}

fn run[T](o ?T) {
	if o != none {
		show(o.n)
		show(o.list[0])
		show(o.list)
	}
}

fn main() {
	run(?Item(Item{1, ['a']}))
}
