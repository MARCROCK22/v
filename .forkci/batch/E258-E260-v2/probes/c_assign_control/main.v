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
	n = half(1) or { 7 }
	n += 1
	n
} else {
	0
}

fn main() {
	println(x)
}
