struct Total {
mut:
	sum int
}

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
		mut n := Total{}
		for i in 0 .. 4 {
			n.sum += opt(i) or { 10 }
		}
		n.sum
	} else {
		0
	}
	println(x)
}
