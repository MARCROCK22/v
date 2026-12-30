type Any = int | string

fn (v Any) label[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	v := Any(1)
	f := v.label[int]
	println(f(5))
}
