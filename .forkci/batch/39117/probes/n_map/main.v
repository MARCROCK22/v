fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	table := {
		'k': chan int{cap: 3}
	}
	println(capacity(table['k']))
}
