struct S {
	q chan int = queue
}

const queue = chan int{cap: 1}
const s = S{}

fn main() {
	S{}.q <- 1
	println(<-s.q)
}
