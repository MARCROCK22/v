import other

type Item = int

pub fn (i Item) str() string {
	return 'main ${int(i)}'
}

fn main() {
	other.show()
	println(Item(4))
}
