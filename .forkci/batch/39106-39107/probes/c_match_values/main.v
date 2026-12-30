const size = 3

const x = match size {
	3 { [1, 2] }
	else { [3] }
}

fn main() {
	println(x)
}
