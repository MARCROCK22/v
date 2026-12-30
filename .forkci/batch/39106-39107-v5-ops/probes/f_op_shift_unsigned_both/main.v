fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut n := 1003
	n >>>= half(4) or { 9 }
	n >>>= half(1) or { 3 }
	return n
}

fn main() {
	println(value())
}
