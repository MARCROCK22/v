enum Color {
	red
	green
	blue
}


const size = 3

const x = match size {
	3 { Color.green }
	else { .red }
}

fn main() {
	println(x)
}
