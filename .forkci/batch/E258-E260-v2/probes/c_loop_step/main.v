fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn yes() bool {
	return true
}

const x = if yes() {
	mut n := 0
	for i := 0; i < 6; i += half(1) or { 2 } {
		n += i
	}
	n
} else {
	0
}

fn main() {
	println(x)
}
