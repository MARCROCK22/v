struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

struct Item {
	n int
}

fn (a Item) < (b Item) bool {
	box := Box{}
	return box.v(a.n) < box.v(b.n)
}

fn main() {
	mut items := [Item{3}, Item{1}, Item{2}]
	items.sort()
	println(items.map(it.n))
}
