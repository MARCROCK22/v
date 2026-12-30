fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	mut m := map[string]thread []T{}
	m['a'] = spawn pair(x)
	t := m['a']
	println(t.wait())
}

fn main() {
	run(1)
	run('s')
}
