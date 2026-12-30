fn main() {
	q := chan ?[3]int{cap: 1}
	q <- ?[3]int([1, 2, 3]!)
	x := <-q
	println(x?)
}
