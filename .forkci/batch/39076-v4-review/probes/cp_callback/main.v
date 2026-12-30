fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

fn apply[T](x T, f fn (T) string) string {
	return f(x)
}

fn opt_text(o ?int) string {
	return 'opt ${num(o)}'
}

fn run[T](o ?T, f fn (?T) string) {
	if o != none {
		println(apply(o, f))
	}
}

fn main() {
	run(?int(3), opt_text)
}
