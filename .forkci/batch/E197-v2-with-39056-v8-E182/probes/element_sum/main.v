type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	v := Any(1)
	fs := [v.tag[int]]
	println(fs[0](5))
}
