type Any = int | string

fn (v &Any) tag[T](x T) string {
	return if *v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	v := Any(1)
	f := unsafe { v.tag[int] }
	println(f(5))
}
