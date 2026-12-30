fn new_value[T]() T {
	return T{}
}

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queue := new_value[&chan int]()
	println(capacity(*queue))
}
