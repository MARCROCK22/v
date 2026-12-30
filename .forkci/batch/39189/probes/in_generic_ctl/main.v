import calc

fn run[T](value T) string {
	t := spawn calc.inc(1)
	return '${value} ${t.wait()}'
}

fn main() {
	println(run('x'))
	println(run(2))
}
