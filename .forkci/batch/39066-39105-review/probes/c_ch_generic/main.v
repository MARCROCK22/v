struct Box[T] {
	q chan T
}

const b = Box[int]{
	q: chan int{cap: 1}
}

fn main() {
	b.q <- 3
	println(<-b.q)
}
