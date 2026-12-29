struct Box {}

fn (b Box) arr[T](x []T) string {
	return '${T.name}:${x}'
}

fn main() {
	mut n := 1
	b := Box{}
	f := fn [mut n, b] () {
		println(b.arr([n]))
	}
	f()
}
