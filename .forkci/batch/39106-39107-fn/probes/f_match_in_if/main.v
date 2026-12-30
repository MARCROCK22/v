const size = 3

fn main() {
	x := if size > 1 {
		match size {
			3 { 1 }
			else { 2 }
		}
	} else {
		0
	}
	println(x)
}
