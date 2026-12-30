type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	v := Any(1)
	f := v.tag[int]
	g := v.tag[string]
	println(f(5))
	println(g('x'))
}
