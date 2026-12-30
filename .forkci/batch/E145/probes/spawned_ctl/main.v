fn describe[T](name T, count ?int) string {
	n := count or { return '${name}: unknown' }
	return '${name}: ${n}'
}

fn main() {
	t := spawn describe[string]('a', none)
	text := t.wait()
	println(text)
}
