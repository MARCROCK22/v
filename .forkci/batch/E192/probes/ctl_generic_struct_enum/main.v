import other

type Item = int

fn (i Item) str() string {
	return 'main ${int(i)}'
}

struct Wrap {
	item Item
	list []Item
}

fn main() {
	other.show(Wrap{Item(4), [Item(4)]})
}
