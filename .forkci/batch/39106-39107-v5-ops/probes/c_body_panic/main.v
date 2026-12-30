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
	n += half(4) or { panic('no') }
	n
} else {
	0
}

fn main() {
	println(x)
}
