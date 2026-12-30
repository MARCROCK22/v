type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn make() fn (int) string {
	v := Any(1)
	return v.tag[int]
}

fn main() {
	f := make()
	println(f(5))
}
