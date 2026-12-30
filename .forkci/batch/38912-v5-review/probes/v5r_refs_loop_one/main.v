struct Item {
	n int
}

fn show(v []&Item) string {
	return '${v.len}${v[0].n}'
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut xs := [[a]]
	for mut x in xs {
		old := x
		n := 1
		x = [b, b]
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
