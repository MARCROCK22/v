fn main() {
	q := chan [3]int{cap: 2}
	q <- [1, 2, 3]!
	select {
		x := <-q {
			println(x)
		}
	}
}
