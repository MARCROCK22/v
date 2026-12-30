const size = 3

fn main() {
	x := match size {
		3 { [1, 2] }
		else { [3] }
	}
	println(x)
}
