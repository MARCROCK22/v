fn add(a [2]int, b [2]int) int {
	return a[0] + a[1] + b[0] + b[1]
}

fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	println(add(<-q, <-q))
}
