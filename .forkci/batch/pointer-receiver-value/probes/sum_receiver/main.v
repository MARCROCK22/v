type Value = int | string

fn (v Value) label(s string) string {
	return s + if v is int { 'int' } else { 'string' }
}

fn main() {
	v := Value('a')
	p := &v
	f := p.label
	println(f('is '))
}
