fn yes() bool {
	return true
}

enum Color {
	red
	green
	blue
}



const x = if yes() { Color.green } else { .red }

fn main() {
	println(x)
}
