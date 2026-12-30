fn main() {
	q := chan [3]int{cap: 2}
	q <- [1, 2, 3]!
	_ := <-q
	_ = q.len
	println(q.len)
}
