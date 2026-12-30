fn show[T](items map[string]T, item T) {
	println('${items} ${item}')
}

fn main() {
	show(none, 1)
}
