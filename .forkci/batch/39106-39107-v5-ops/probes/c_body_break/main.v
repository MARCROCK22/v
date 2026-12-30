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
	mut n := 5
	for i in 2 .. 9 {
		n += half(i) or { break }
	}
	n
} else {
	0
}

fn main() {
	println(x)
}
