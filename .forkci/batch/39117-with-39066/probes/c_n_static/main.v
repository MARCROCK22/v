fn capacity(ch chan int) int {
	return ch.cap
}

fn next() int {
	unsafe {
		mut static q := chan int{cap: 2}
		return capacity(q)
	}
}

fn main() {
	println(next())
	println(next())
}
