struct Item {
	n int
}

fn main() {
	xs := [Item{1}, Item{2}]
	println(xs.map(if it.n > 0 {
		old := it
		n := 1
		old.n + n
	} else {
		0
	}))
	refs := [&Item{3}]
	println(refs.map(if it.n > 0 {
		old := it
		n := 1
		old.n + n
	} else {
		0
	}))
}
