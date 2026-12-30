import m



fn main() {
	h := m.HasAny{}
	for a in [h.b, h.c] {
		if a is m.Box {
			println(a.s())
		}
	}
}
