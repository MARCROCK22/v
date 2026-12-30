const size = 3

const x = if size > 1 {
	match size {
		3 { 1 }
		else { 2 }
	}
} else {
	0
}

fn main() {
	println(x)
}
