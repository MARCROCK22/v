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
	value string
	n     int
}

struct Keep {
	item ?Item
}

fn run(k Keep) {
	item := k.item
	if item != none {
		println(id(item).value)
		println('${id(item).n} ${id(item.value)}')
		println(same(item, item))
		text := '${id(item)}'
		println(text.contains('w'))
		show(item.value)
	}
}

fn main() {
	run(Keep{
		item: Item{'w', 2}
	})
}
