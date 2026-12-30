struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

struct Item {}

fn (i Item) str() string {
	b := Box{}
	return 'v${b.v(4)}'
}

struct List {
	items []Item
}

fn main() {
	println([Item{}, Item{}])
}
