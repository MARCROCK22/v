fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	mut m := map[string][2]int{}
	m['k'] = <-q
	println(m['k'])
}
