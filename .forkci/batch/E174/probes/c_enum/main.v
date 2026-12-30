enum Color {
	red
	blue
}

fn color() ?Color {
	return .blue
}

const x = color()

fn run() {
	if x != none {
		println(x == .blue)
	}
}

fn main() {
	run()
}
