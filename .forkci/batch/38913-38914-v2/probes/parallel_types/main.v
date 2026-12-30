fn show[T](x T) string {
	return T.name
}

fn walk[T](mut l []T) {
	for mut x in l {
		f := fn [mut x] [T] () string {
			return show(x) + show(dump(x))
		}
		println(f())
	}
}

fn main() {
	mut a := [1]
	mut b := ['s']
	mut c := [[1.5]]
	walk(mut a)
	walk(mut b)
	walk(mut c)
}
