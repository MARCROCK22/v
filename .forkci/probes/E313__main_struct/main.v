import other

struct Item {
	s int
}

fn (i Item) str() string {
	return 'main ${i.s}'
}

fn main() {
	other.show()
	println(Item{4})
}
