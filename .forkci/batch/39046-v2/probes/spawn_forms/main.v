import calc

fn inc(n int) int {
	return n + 1
}

fn work() int {
	return 1
}

fn send(n int) int {
	return n
}

fn main() {
	println(calc.get())
	println(inc(1))
	println(work())
	println(send(5))
}
