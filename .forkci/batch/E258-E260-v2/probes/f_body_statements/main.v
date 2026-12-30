fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut n := 5
	mut missed := 0
	n += half(1) or {
		missed++
		missed * 10
	}
	n += missed
	return n
}

fn main() {
	println(value())
}
