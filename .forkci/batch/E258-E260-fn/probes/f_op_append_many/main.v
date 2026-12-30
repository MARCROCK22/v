fn many(n int) ?[]int {
	if n > 0 {
		return [n]
	}
	return none
}

fn yes() bool {
	return true
}

fn main() {
	x := if yes() {
		mut n := []int{}
		for i in 0 .. 4 {
			n << many(i) or { [9, 9] }
		}
		n
	} else {
		[]int{}
	}
	println(x)
}
