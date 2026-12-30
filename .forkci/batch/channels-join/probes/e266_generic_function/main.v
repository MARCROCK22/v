fn new_queue[T](size int) ?chan T {
	return ?chan T{cap: size}
}

fn main() {
	words := new_queue[string](1) or { panic('missing channel') }
	words <- 'hello'
	word := <-words
	println(word)
	numbers := new_queue[int](2) or { panic('missing channel') }
	println(numbers.cap)
}
