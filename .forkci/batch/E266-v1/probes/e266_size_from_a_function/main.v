fn capacity(ch chan int) int {
	return ch.cap
}

fn size() int {
	println('size')
	return 2
}

fn main() {
	queue := ?chan int{cap: size()}
	ch := queue or { panic('missing channel') }
	println(capacity(ch))
}
