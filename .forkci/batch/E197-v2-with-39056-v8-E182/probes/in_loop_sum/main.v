type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	mut fs := []fn (int) string{}
	for v in [Any(1), Any('s')] {
		fs << v.tag[int]
	}
	for f in fs {
		println(f(5))
	}
}
