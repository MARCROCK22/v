import other

type Item = string

fn (i Item) str() string {
	return 'main ${string(i)}'
}

fn main() {
	other.show_item()
	println('---')
	other.show_twin_item()
	println('---')
	println(Item('x'))
	println([Item('x')])
}
