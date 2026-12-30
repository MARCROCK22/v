fn main() {
	mut names := ['a', 'b']
	for mut s in names {
		f := [s, s]!
		println(f[0] + f[1])
	}
}
