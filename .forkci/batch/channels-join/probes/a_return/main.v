type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn make(n int) Jobs {
	return Jobs{cap: n}
}

fn main() {
	println(capacity(make(8)))
}
