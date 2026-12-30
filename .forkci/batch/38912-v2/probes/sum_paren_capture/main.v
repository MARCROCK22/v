type Sum = int | string

fn show[T](x T) string {
	return '${T.name}:${x}'
}

fn main() {
	mut o := Sum(7)
	f := fn [mut o] () {
		println(show((o)))
	}
	f()
}
