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
	if k.item != none {
		println(id(k.item).value)
		println('${id(k.item).n} ${id(k.item.value)}')
		println(same(k.item, k.item))
		text := '${id(k.item)}'
		println(text.contains('w'))
		show(k.item.value)
	}
}

fn main() {
	run(Keep{
		item: Item{'w', 2}
	})
}
