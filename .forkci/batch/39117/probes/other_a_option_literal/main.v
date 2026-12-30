type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queue := ?Jobs{cap: 2}
	x := queue or { Jobs{} }
	println(capacity(x))
}
