struct Box {}

fn (b Box) name[T](_ T) string {
	return T.name
}

fn main() {
	mut o := ?int(3)
	b := Box{}
	f := fn [mut o, b] () {
		println(b.name(o))
	}
	f()
}
