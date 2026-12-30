fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn yes() bool {
	return true
}

fn main() {
	x := if yes() {
		mut n := [1, 2, 3, 4]
		for i in 0 .. 4 {
			n[i] += opt(i) or { 10 }
		}
		n
	} else {
		[]int{}
	}
	println(x)
}
