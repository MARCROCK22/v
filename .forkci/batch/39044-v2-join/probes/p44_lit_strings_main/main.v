fn main() {
	mut names := ['a', 'b']
	for mut n in names {
		println([n])
		println('${[n]}')
		l := [n]
		println(l)
		n = 'c'
		println(l)
	}
}
