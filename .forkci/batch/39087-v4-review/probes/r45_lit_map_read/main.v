fn main() {
	mut l := {
		'a': 1
	}
	mut v := &l
	f := fn (mut m &map[string]int) {
		println(m['a'])
		m['b'] = 2
		println(m.len)
	}
	f(mut v)
	println(v.len)
}
