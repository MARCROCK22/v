fn next[T](q chan T) T {
	x := <-q
	return x
}

fn main() {
	q := chan [3]int{cap: 1}
	q <- [1, 2, 3]!
	println(next(q))
	r := chan int{cap: 1}
	r <- 5
	println(next(r))
}
