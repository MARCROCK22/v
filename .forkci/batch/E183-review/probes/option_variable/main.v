fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	mut x := ?[2]int(none)
	x = <-q
	println(x or { [0, 0]! })
}
