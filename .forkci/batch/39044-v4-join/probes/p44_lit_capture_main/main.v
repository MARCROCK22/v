fn main() {
	mut a := [1, 2]
	for mut n in a {
		f := fn [mut n] () string {
			n += 4
			return [n].str() + [n, 9].reverse().str()
		}
		println(f())
		g := fn [n] () string {
			return [n].str() + [n, 9].reverse().str()
		}
		println(g())
	}
}
