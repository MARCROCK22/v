struct Box {}

fn (b Box) show[T](x T) string {
	return '${x}'
}

fn main() {
	mut o := ?string('ab')
	b := Box{}
	f := fn [mut o, b] () {
		if o != none && b.show(o).len > 0 {
			println('yes')
		}
	}
	f()
}
