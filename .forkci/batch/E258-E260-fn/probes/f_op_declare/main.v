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
		mut n := 0
		for i in 0 .. 4 {
			v := opt(i) or { 10 }
			n += v
		}
		n
	} else {
		0
	}
	println(x)
}
