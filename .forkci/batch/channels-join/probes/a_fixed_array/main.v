type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	list := [Jobs{cap: 1}, Jobs{cap: 2}]!
	println(capacity(list[1]))
}
