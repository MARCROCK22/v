type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn run[T](x T) {
	v := Any(1)
	f := v.tag[T]
	println(f(x))
}

fn main() {
	run(5)
	run('x')
}
