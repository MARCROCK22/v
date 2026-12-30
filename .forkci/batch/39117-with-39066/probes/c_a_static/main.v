type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn next() int {
	unsafe {
		mut static q := Jobs{cap: 2}
		return capacity(q)
	}
}

fn main() {
	println(next())
	println(next())
}
