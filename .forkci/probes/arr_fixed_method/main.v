struct Box {}

fn (b Box) fix[T](x [2]T) string {
	return T.name
}

fn fix[T](x [2]T) string {
	return T.name
}

fn main() {
	mut n := 1
	b := Box{}
	f := fn [mut n, b] () {
		println('${b.fix([n, n]!)} ${fix([n, n]!)}')
	}
	f()
}
