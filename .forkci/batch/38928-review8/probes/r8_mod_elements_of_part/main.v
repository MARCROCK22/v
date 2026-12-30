import m

fn main() {
	s := m.Item{}.shape
	if s is m.Circle {
		println(s.v)
	} else {
		println('no variant')
	}
}
