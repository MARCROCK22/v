fn yes() bool {
	return true
}

enum Color {
	red
	green
	blue
}



fn main() {
	x := if yes() { Color.green } else { Color.red }
	println(x)
}
