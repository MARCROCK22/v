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
	for i in 0 .. 5 {
		n += half(i) or { continue }
	}
	n
} else {
	0
}

fn main() {
	println(x)
}
