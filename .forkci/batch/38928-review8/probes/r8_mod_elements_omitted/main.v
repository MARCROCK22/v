import m

fn main() {
	s := []m.Item{len: 2}[1].shape
	if s is m.Circle {
		println(s.v)
	} else {
		println('no variant')
	}
}
