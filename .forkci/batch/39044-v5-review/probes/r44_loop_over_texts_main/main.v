fn main() {
	mut names := ['a', 'b']
	for mut s in names {
		for t in [s, s] {
			println(t)
		}
	}
}
