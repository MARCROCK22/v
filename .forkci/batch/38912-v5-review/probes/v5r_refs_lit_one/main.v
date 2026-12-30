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
	mut x := [a]
	run := fn (mut x []&Item, other []&Item) {
		old := x
		n := 1
		x = other
		println('${show(old)} ${show(x)} ${n}')
	}
	run(mut x, [b, b])
	println(show(x))
}
