fn sum(a [4]int) int {
	mut n := 0
	for v in a {
		n += v
	}
	return n
}

fn make(n int) [4]int {
	return [4]int{init: n}
}

fn main() {
	println(sum([4]int{init: 7}))
	println(make(5)[3])
	println(sum(make(6)))
}
