type Rows = chan [3]int

fn next(q Rows) int {
	x := <-q
	return x[2]
}

fn main() {
	q := chan [3]int{cap: 1}
	q <- [1, 2, 3]!
	println(next(q))
}
