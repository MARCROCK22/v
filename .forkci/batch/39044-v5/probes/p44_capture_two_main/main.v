fn main() {
	mut a := [1, 2]
	mut names := ['a', 'b']
	for mut x in a {
		for mut n in names {
			f := fn [x, n] () string {
				return n + (x + 1).str()
			}
			println(f())
		}
	}
}
