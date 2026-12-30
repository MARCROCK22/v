fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	list := []chan int{len: 3, init: chan int{cap: 4}}
	println(capacity(list[2]))
}
