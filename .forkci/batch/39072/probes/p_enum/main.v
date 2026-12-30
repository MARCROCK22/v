enum Color {
	red
	green
}

fn main() {
	mut a := [Color.red, .green]
	println(a.last() == .green)
	println(int(a.last()) + 1)
}
