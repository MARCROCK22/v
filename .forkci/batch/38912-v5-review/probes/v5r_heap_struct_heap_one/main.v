@[heap]
struct Big {
	n int
}

fn show(v Big) string {
	return '${v.n}'
}

struct Keep {
mut:
	p &Big = unsafe { nil }
}

fn run(mut keep Keep) {
	mut x := Big{1}
	keep.p = &x
	old := x
	n := 1
	x = Big{2}
	println('${show(old)} ${show(x)} ${n}')
}

fn main() {
	mut keep := Keep{}
	run(mut keep)
	println(show(*keep.p))
}
