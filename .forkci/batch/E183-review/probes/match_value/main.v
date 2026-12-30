fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	x := match q.len {
		0 { [0, 0]! }
		else { <-q }
	}
	println(x)
}
