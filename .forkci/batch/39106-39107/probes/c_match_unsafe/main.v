const size = 3

const x = unsafe {
	match size {
		3 { 1 }
		else { 2 }
	}
}

fn main() {
	println(x)
}
