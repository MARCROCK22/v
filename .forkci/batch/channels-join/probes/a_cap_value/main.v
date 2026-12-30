type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	n := 2
	println(capacity(Jobs{cap: n + 1}))
	println(capacity(Jobs{}))
}
