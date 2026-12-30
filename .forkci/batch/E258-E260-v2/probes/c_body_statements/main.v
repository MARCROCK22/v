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
	mut missed := 0
	n += half(1) or {
		missed++
		missed * 10
	}
	n += missed
	n
} else {
	0
}

fn main() {
	println(x)
}
