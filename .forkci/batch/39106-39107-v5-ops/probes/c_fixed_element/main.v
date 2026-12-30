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
	mut list := [1, 5]!
	list[1] += half(1) or { 10 }
	list[1] *= half(4) or { 10 }
	list[1]
} else {
	0
}

fn main() {
	println(x)
}
