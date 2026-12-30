fn main() {
	mut names := ['a', 'b']
	for mut s in names {
		println([]string{len: 2, init: s})
	}
}
