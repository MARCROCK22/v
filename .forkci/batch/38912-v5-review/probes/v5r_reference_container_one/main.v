struct Item {
	n int
}

fn main() {
	items := [Item{1}, Item{2}]
	for x in &items {
		old := x
		n := 1
		println(old.n + n)
	}
	numbers := [1, 2]
	view := &numbers
	for x in view {
		old := x
		n := 1
		println(old + n)
	}
}
