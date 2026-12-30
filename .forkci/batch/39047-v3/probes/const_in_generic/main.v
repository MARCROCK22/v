struct Item {
	n    int = 4
	name string
}

const item = $zero(Item)

fn show[T](x T) string {
	return '${x} ${item.n} ${item == Item{}}'
}

fn main() {
	println(show(1))
}
