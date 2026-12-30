const big = true

const q = if big { chan int{cap: 2} } else { chan int{} }

fn main() {
	q <- 2
	println(<-q)
	println(q.cap)
}
