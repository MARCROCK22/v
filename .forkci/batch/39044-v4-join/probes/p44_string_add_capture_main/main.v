fn main() {
	mut names := ['a', 'b']
	for mut name in names {
		f := fn [mut name] () {
			println(name + '!')
		}
		f()
		g := fn [name] () string {
			return name + '?'
		}
		println(g())
	}
}
