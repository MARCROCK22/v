struct Adder {
	n int
}

fn (s Adder) total(a [2]int) int {
	return s.n + a[0] + a[1]
}

fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	println(Adder{10}.total(<-q))
}
