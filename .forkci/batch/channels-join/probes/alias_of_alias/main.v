type Jobs = chan int
type Shared = Jobs

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queue := Shared{cap: 3}
	println(capacity(queue))
	println(capacity(Shared{}))
}
