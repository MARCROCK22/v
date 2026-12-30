type Any = int | string

fn (mut v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	mut v := Any(1)
	f := v.tag[int]
	println(f(5))
}
