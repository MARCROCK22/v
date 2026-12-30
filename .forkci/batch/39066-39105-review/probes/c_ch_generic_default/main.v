struct Box[T] {
	q chan T = chan T{cap: 2}
}

const b = Box[int]{}

fn main() {
	b.q <- 3
	println(<-b.q)
	println(b.q.cap)
}
