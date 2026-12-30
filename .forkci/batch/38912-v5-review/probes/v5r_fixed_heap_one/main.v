fn show(v [2]int) string {
	return '${v[0]}${v[1]}'
}

struct Keep {
mut:
	p &[2]int = unsafe { nil }
}

fn run(mut keep Keep) {
	mut x := [1, 2]!
	keep.p = &x
	old := x
	n := 1
	x = [3, 4]!
	println('${show(old)} ${show(x)} ${n}')
}

fn main() {
	mut keep := Keep{}
	run(mut keep)
	println(show(*keep.p))
}
