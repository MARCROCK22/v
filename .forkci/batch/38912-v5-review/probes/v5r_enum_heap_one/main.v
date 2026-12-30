enum Color {
	red
	blue
}

fn show(v Color) string {
	return '${v}'
}

struct Keep {
mut:
	p &Color = unsafe { nil }
}

fn run(mut keep Keep) {
	mut x := Color.red
	keep.p = &x
	old := x
	n := 1
	x = Color.blue
	println('${show(old)} ${show(x)} ${n}')
}

fn main() {
	mut keep := Keep{}
	run(mut keep)
	println(show(*keep.p))
}
