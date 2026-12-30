fn call_at(m map[string]fn (int) string) string {
	f := m['k'] or { return 'none' }
	return f(2)
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v, w := {
		'k': fn (n int) string {
			return 'd${n * 2}'
		}
	}, true
	println(call_at(v))
	g := id(v)
	println(call_at(g))
	println(w)
}

fn main() {
	run(1)
	run('s')
}
