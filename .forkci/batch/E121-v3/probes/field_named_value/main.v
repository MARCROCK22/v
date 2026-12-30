fn kind[T](x T) string {
	return T.name
}

fn show[T](x T) string {
	return '${T.name}: ${x}'
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn turned[T](list []T, x T) string {
	return '${T.name} ${list.len}'
}

struct Item {
	value string
	ok    int
}

fn run[T](x T, o ?Item) {
	if o != none {
		println('${show(o.value)} ${show(o.ok)}')
	}
	println(show(x))
}

fn main() {
	run(1, ?Item(Item{'v', 5}))
}
