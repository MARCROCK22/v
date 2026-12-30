fn first(q chan [2]int) ![2]int {
	return <-q
}

fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	println(first(q) or { [0, 0]! })
}
