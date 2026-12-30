const size = 3

const x = match size {
	3 {
		a := 2
		a * 5
	}
	else {
		0
	}
}

fn main() {
	println(x)
}
