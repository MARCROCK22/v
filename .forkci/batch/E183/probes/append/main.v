fn main() {
	q := chan [3]int{cap: 2}
	q <- [1, 2, 3]!
	mut all := [][3]int{}
	all << <-q
	println(all)
}
