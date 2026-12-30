type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

const list = [Jobs{cap: 1}, Jobs{cap: 3}]!

fn main() {
	println(capacity(list[1]))
}
