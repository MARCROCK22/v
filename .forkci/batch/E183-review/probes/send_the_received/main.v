fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	r := chan [2]int{cap: 1}
	r <- <-q
	x := <-r
	println(x)
}
