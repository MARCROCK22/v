struct Item {
	n int
}

type Ref = &Item

fn show(v Ref) string {
	return '${v.n}'
}

struct Keep {
mut:
	p &Ref = unsafe { nil }
}

fn run(mut keep Keep) {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut x := unsafe { Ref(a) }
	keep.p = &x
	old := x
	n := 1
	x = unsafe { Ref(b) }
	println('${show(old)} ${show(x)} ${n}')
}

fn main() {
	mut keep := Keep{}
	run(mut keep)
	println(show(*keep.p))
}
