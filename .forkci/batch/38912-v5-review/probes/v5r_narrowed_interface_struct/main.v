struct Item {
	n int
}

interface Getter {
	get() int
}

fn (i Item) get() int {
	return i.n
}

fn main() {
	mut xs := [Getter(Item{4})]
	for mut x in xs {
		if mut x is Item {
			old, n := x, 1
			println(old.n + n)
		}
	}
}
