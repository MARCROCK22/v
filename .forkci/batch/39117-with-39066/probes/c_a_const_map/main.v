type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

const table = {
	'k': Jobs{cap: 3}
}

fn main() {
	println(capacity(table['k']))
}
