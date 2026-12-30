struct Item {
	n int
}

fn show(v [2]&Item) string {
	return '${v[0].n}${v[1].n}'
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut x := [a, b]!
	run := fn (mut x [2]&Item, other [2]&Item) {
		old := x
		n := 1
		x = other
		println('${show(old)} ${show(x)} ${n}')
	}
	run(mut x, [b, b]!)
	println(show(x))
}
