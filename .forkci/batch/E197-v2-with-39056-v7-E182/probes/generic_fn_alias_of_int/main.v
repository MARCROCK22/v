type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn run[T](x T) {
	v := Id(3)
	f := v.tag[T]
	println(f(x))
}

fn main() {
	run(5)
	run('x')
}
