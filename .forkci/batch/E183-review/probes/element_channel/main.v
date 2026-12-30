fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	list := [q]
	x := <-list[0]
	println(x)
}
