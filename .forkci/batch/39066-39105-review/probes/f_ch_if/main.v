const big = true

fn main() {
	q := if big { chan int{cap: 2} } else { chan int{} }
	q <- 2
	println(<-q)
	println(q.cap)
}
