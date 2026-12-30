fn first(q chan [2]int) (int, [2]int) {
	return 7, <-q
}

fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	n, x := first(q)
	println(n)
	println(x)
}
