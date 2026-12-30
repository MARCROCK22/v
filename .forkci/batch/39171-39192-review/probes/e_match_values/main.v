fn main() {
	for x in [-1 2] {
		y := match x {
			-1 { [1 -2] }
			else { [3 - 4] }
		}
		println(y)
	}
}
