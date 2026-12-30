fn opt[T](x ?T) string {
	_ = x
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		f := fn [o] [T] () string {
			return opt(o)
		}
		println(f())
	}
}

fn main() {
	run(?int(3))
}
