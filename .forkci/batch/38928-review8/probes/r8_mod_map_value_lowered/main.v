import m

fn main() {
	s := m.Item{}.m['x'] or { panic('none') }
	if s is m.Circle {
		println(s.v)
	} else {
		println('no variant')
	}
}
