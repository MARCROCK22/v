fn main() {
	q := chan [3]int{cap: 2}
	q <- [1, 2, 3]!
	q <- [4, 5, 6]!
	for x in <-q {
		println(x)
	}
	for i in 0 .. 1 {
		y := <-q
		println(y[i])
	}
}
