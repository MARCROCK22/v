import m

fn main() {
	s := m.Item{}.make()
	if s is m.Circle {
		println(s.v)
	} else {
		println('no variant')
	}
}
