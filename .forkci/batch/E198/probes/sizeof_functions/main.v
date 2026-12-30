fn sum(a [sizeof(u32)]int) int {
	mut n := 0
	for v in a {
		n += v
	}
	return n
}

fn make(n int) [sizeof(u32)]int {
	return [sizeof(u32)]int{init: n}
}

fn main() {
	println(sum([sizeof(u32)]int{init: 7}))
	println(make(5)[3])
	println(sum(make(6)))
}
