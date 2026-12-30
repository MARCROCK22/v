const size = 3

fn main() {
	x := match size {
		3 {
			a := 2
			a * 5
		}
		else {
			0
		}
	}
	println(x)
}
