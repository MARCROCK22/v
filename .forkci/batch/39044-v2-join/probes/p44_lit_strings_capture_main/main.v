fn main() {
	mut names := ['a', 'b']
	for mut n in names {
		f := fn [mut n] () string {
			return [n].str() + [n, 'z'].reverse().join('-')
		}
		println(f())
		g := fn [n] () string {
			return [n].str() + [n, 'z'].reverse().join('-')
		}
		println(g())
	}
	mut s := 'x'
	h := fn [mut s] () string {
		s += 'y'
		return [s].str()
	}
	println(h())
}
