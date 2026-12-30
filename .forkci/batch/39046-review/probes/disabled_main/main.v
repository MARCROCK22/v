import calc

@[if trace_probe ?]
fn trace(n int) {
	println('trace ${n}')
}

fn main() {
	println(calc.get())
	trace(2)
}
