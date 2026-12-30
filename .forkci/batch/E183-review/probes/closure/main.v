fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	f := fn [q] () [2]int {
		return <-q
	}
	println(f())
}
