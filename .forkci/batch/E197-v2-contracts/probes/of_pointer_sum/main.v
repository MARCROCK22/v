type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	v := Any(1)
	p := &v
	f := p.tag[int]
	println(f(5))
}
