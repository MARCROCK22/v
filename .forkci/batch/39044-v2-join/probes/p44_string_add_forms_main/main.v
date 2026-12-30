fn main() {
	mut names := ['a', 'b']
	for mut name in names {
		println('!' + name)
		println(name + name)
		println(name + '-' + name)
		print(name + '\n')
		s := name + '?'
		println(s)
		println('${name + "#"}')
	}
}
