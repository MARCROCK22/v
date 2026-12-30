import m



fn main() {
	s := m.Box{}.s
	if s is m.Circle {
		println(s.r)
	}
}
