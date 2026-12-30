type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn use(f fn (int) string) {
	println(f(5))
}

fn main() {
	v := Any(1)
	use(v.tag[int])
}
