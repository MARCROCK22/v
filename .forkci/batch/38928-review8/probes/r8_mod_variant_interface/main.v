import m

fn main() {
	s := m.Item{}.shape
	if s is m.Circle {
		println(s.v.get())
	} else {
		println('no variant')
	}
}
