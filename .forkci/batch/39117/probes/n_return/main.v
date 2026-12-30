fn capacity(ch chan int) int {
	return ch.cap
}

fn make(n int) chan int {
	return chan int{cap: n}
}

fn main() {
	println(capacity(make(8)))
}
