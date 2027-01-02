import users

type Item = int

fn (i Item) str() string {
	return 'main ${int(i)}'
}

fn main() {
	users.show_item()
	println('---')
	users.show_twin_item()
	println('---')
	println(Item(4))
}
