fn capacity(ch chan int) int {
	return ch.cap
}

const table = {
	'k': chan int{cap: 3}
}

fn main() {
	println(capacity(table['k']))
}
