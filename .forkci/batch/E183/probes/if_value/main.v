fn main() {
	q := chan [3]int{cap: 2}
	q <- [1, 2, 3]!
	x := if q.len > 0 { <-q } else { [0, 0, 0]! }
	println(x)
}
