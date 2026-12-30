struct Item {
	n int
}

fn show(v ?&Item) string {
	x := v or { return 'none' }
	return '${x.n}'
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut xs := [?&Item(a)]
	for mut x in xs {
		old := x
		n := 1
		x = ?&Item(b)
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
