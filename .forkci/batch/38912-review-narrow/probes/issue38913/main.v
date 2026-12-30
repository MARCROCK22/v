fn set[T](x T) string {
	return '${T.name}:${x}'
}

fn main() {
	mut n := 1
	f := fn [mut n] () {
		println(set(n))
		println(set(dump(n)))
	}
	f()
}
