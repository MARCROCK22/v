fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut list := [1, 5]!
	list[1] += half(1) or { 10 }
	list[1] *= half(4) or { 10 }
	return list[1]
}

fn main() {
	println(value())
}
