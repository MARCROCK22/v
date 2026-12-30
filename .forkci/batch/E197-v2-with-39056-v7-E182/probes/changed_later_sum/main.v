type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	mut v := Any(1)
	f := v.tag[int]
	v = Any('s')
	println(f(5))
	println(v.tag[int](5))
}
