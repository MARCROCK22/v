import lib

enum Mode {
	y
	on
}

fn main() {
	m := map[string]lib.Box{}
	b := m['a'] or { lib.Box{} }
	println('${b.m} ${b.n}')
}
