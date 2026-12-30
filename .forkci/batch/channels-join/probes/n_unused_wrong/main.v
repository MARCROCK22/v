fn capacity(ch chan int) int {
	return ch.cap
}

fn unused() {
	_ = chan int{len: 3}
}

fn main() {
	println(1)
}
