struct Box {}

fn (b Box) first[T](x []T) T {
	return x[0]
}

fn main() {
	mut n := 1
	b := Box{}
	f := fn [mut n, b] () {
		println(b.first([n]) + 1)
	}
	f()
}
