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
		mut n := {
			'k': 1
		}
		for i in 0 .. 4 {
			n['k'] += opt(i) or { 10 }
		}
		n['k']
	} else {
		0
	}
	println(x)
}
