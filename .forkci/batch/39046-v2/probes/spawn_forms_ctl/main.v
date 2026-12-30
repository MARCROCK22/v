import calc

fn own_inc(n int) int {
	return n + 1
}

fn own_work() int {
	return 1
}

fn own_send(n int) int {
	return n
}

fn main() {
	println(calc.get())
	println(own_inc(1))
	println(own_work())
	println(own_send(5))
}
