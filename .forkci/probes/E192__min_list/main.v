import other

type Item = int

fn (i Item) str() string {
	return 'main'
}

fn main() {
	other.show()
	println(Item(4))
}
