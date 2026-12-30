struct Box[T] {
	q chan T = chan T{cap: 2}
}

fn main() {
	b := Box[int]{}
	b.q <- 3
	println(<-b.q)
	println(b.q.cap)
}
