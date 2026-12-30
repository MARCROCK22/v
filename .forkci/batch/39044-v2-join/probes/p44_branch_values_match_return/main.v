fn pick(mut a []int) int {
	for mut x in a {
		return match true {
			x > 1 { 7 }
			else { x }
		}
	}
	return 0
}

fn main() {
	mut a := [1, 2]
	println(pick(mut a))
}
