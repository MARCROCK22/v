fn show[K, V](key K, count ?int, value ?V) {
	println('${key} ${count == none} ${value == none}')
}

fn main() {
	show('a', none, none)
}
