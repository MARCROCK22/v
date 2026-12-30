fn real(n int) ?f64 {
	if n % 2 == 0 {
		return f64(n) / 4
	}
	return none
}

fn value() f64 {
	mut n := 1.5
	n += real(1) or { 0.25 }
	n *= real(2) or { 0.25 }
	return n
}

fn main() {
	println(value())
}
