type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn unused() {
	_ = Jobs{len: 3}
}

fn main() {
	println(1)
}
