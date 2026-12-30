type Any = int | string

fn (v Any) tag(x int) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	v := Any(1)
	f := v.tag
	println(f(5))
}
