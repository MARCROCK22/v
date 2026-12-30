fn main() {
	q := chan [3]int{cap: 2}
	q <- [1, 2, 3]!
	mut x := [3]int{}
	x = <-q
	println(x)
}
