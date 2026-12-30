fn capacity(ch chan int) int {
	return ch.cap
}

fn first[T](q chan T) T {
	return <-q
}

fn main() {
	queue := chan int{cap: 1}
	queue <- 6
	println(first(queue))
}
