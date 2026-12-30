fn opt_f(n int) ?f64 {
	if n > 0 {
		return n + 0.5
	}
	return none
}

fn yes() bool {
	return true
}

fn main() {
	x := if yes() {
		mut n := 0.5
		for i in 0 .. 4 {
			n += opt_f(i) or { 10.0 }
		}
		n
	} else {
		0.0
	}
	println(x)
}
