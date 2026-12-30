type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	list := []Jobs{len: 3, init: Jobs{cap: 4}}
	println(capacity(list[2]))
}
