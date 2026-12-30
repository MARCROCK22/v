struct Item {
	n int
}

fn show(v ?&Item) string {
	x := v or { return 'none' }
	return '${x.n}'
}

struct Keep {
mut:
	p &?&Item = unsafe { nil }
}

fn run(mut keep Keep) {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut x := ?&Item(a)
	keep.p = &x
	old := x
	n := 1
	x = ?&Item(b)
	println('${show(old)} ${show(x)} ${n}')
}

fn main() {
	mut keep := Keep{}
	run(mut keep)
	println(show(*keep.p))
}
