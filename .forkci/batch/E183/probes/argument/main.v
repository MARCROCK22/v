fn sum(x [3]int) int {
	return x[0] + x[1] + x[2]
}

fn main() {
	q := chan [3]int{cap: 2}
	q <- [1, 2, 3]!
	println(sum(<-q))
}
