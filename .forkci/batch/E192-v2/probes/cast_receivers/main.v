import other

type Item = int

fn (i Item) str() string {
	return 'main ${int(i)}'
}

fn (i Item) kind() string {
	return 'main kind'
}

type Color = int

fn (c Color) str() string {
	return 'main color'
}

fn main() {
	other.show()
	println(Item(4))
	println(Item(4).kind())
	println((Item(4)).str())
	println(Color(1))
}
