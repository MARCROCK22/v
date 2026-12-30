enum Color {
	red
	green
	blue
}


const size = 3

fn main() {
	x := match size {
		3 { Color.green }
		else { .red }
	}
	println(x)
}
