fn next(q chan [3]int) [3]int {
	return <-q
}

fn main() {
	q := chan [3]int{cap: 2}
	q <- [1, 2, 3]!
	println(next(q))
}
