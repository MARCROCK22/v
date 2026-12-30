type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	vs := [Any('s'), Any(1)]
	f := vs[1].tag[int]
	println(f(5))
}
