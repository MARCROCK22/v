fn arr[T](x []T) string {
	return '${T.name}:${x}'
}

fn main() {
	mut n := 1
	f := fn [mut n] () {
		println(arr([n]))
	}
	f()
}
