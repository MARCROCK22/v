fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	mut rows := [[0, 0]!, [0, 0]!]
	rows[1] = <-q
	println(rows)
}
