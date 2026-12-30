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
	mut n := 3
	n **= half(4) or { 9 }
	n **= half(1) or { 3 }
	n
} else {
	0
}

fn main() {
	println(x)
}
