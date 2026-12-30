fn main() {
	q := chan [2][2]int{cap: 1}
	q <- [[1, 2]!, [3, 4]!]!
	x := <-q
	println(x[1][0])
}
