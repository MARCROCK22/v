fn main() {
	q := chan [3]int{cap: 1}
	q.close()
	x := <-q
	println(x)
}
