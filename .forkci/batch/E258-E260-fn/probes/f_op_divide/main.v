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
		mut n := 720
		for i in 0 .. 4 {
			n /= opt(i) or { 4 }
		}
		n
	} else {
		0
	}
	println(x)
}
