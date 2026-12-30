type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	table := {
		'k': Jobs{cap: 3}
	}
	println(capacity(table['k']))
}
