enum Color {
	red
	blue
}

fn color() ?Color {
	return .blue
}

fn run(x ?Color) {
	if x != none {
		println(x == .blue)
	}
}

fn main() {
	run(color())
}
