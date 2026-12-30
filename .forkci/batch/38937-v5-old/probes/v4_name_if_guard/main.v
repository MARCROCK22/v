import m



fn main() {
	x := {
		'a': 500
	}
	if size := x['a'] {
		println(m.Box{}.s() + ' ${size}')
	}
}
