import other

struct Item {
	s string
}

fn (i Item) str() string {
	return 'main ${i.s}'
}

fn main() {
	other.show_item()
	println('---')
	other.show_twin_item()
	println('---')
	println(Item{'x'})
	println([Item{'x'}])
}
