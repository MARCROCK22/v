struct Item {
mut:
	n int
}

fn run(mut a ?Item) {
	if mut x := a {
		old, n := x, 1
		x.n = 5
		println('${old.n} ${x.n} ${n}')
	}
}

fn main() {
	mut o := ?Item(Item{1})
	run(mut o)
	x := o or { return }
	println(x.n)
}
