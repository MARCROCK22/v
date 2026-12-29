struct Box {}

fn show[T](x T) string {
	return T.name
}

fn (b Box) set[T](x T) string {
	return T.name
}

fn main() {
	mut n := 1
	b := Box{}
	f := fn [mut n, b] () {
		n++
		println('function: ${show(n)}')
		println('method: ${b.set(n)}')
	}
	f()
}
