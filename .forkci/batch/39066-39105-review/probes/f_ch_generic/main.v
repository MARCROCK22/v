struct Box[T] {
	q chan T
}

fn main() {
	b := Box[int]{
		q: chan int{cap: 1}
	}
	b.q <- 3
	println(<-b.q)
}
