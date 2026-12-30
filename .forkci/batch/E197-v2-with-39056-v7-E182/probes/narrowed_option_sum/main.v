type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn run(v ?Any) {
	if v != none {
		f := v.tag[int]
		println(f(5))
	}
}

fn main() {
	run(Any(1))
}
