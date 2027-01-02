import other

type Item = int

fn (i Item) str() string {
	return 'main ${int(i)}'
}

fn main() {
	other.show_item()
	println('---')
	other.show_twin_item()
	println('---')
	println(Item(4))
	println([Item(4)])
}
