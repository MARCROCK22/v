struct Item {
	n    int = 4
	name string
}

fn main() {
	number := $zero(int)
	text := $zero(string)
	item := $zero(Item)
	println('${number}')
	println('[${text}]')
	println('${item.n}')
}
