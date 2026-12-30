struct Item {
	n int
}

fn show(v ?&Item) string {
	x := v or { return 'none' }
	return '${x.n}'
}

fn run(mut x ?&Item, other ?&Item) {
	old := x
	n := 1
	x = other
	println('${show(old)} ${show(x)} ${n}')
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut x := ?&Item(a)
	run(mut x, ?&Item(b))
	println(show(x))
}
