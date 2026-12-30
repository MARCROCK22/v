import calc

@[noreturn]
fn stop(n int) {
	println('stop')
	exit(n)
}

fn main() {
	println(calc.get())
	stop(0)
}
