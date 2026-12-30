fn main() {
	q := chan [3]int{cap: 2}
	q <- [1, 2, 3]!
	q.close()
	_ = <-q or { [9, 9, 9]! }
	y := <-q or { [0, 0, 7]! }
	println(y)
}
