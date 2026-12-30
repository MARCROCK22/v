fn text[T](x T, f fn (T) string) string {
	return T.name
}

fn kind(o ?int) string {
	return if o == none { 'none' } else { 'some' }
}

fn run[T](o ?T) {
	if o != none {
		println(text(o, kind))
	}
}

fn main() {
	run(?int(3))
}
