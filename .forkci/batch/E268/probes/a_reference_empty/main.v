type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queue := &Jobs{}
	println(capacity(*queue))
}
