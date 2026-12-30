fn show[K, V](key K, value ?V) {
	println('${key} ${value == none}')
}

fn main() {
	show(1, none)
}
