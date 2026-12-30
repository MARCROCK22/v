fn opt[T](x ?T) string {
	_ = x
	return T.name
}

fn run(o ?int) {
	if o != none {
		f := fn [o] () string {
			return opt(o)
		}
		println(f())
	}
}

fn main() {
	run(?int(3))
}
