import m

type Own = m.Box | string

fn main() {
	a := m.HasAny{}.a
	if a is m.Box {
		println(a.s())
	}
	b := m.Any{}
	if b is m.Box {
		println(b.s())
	}
	c := Own{}
	if c is m.Box {
		println(c.s())
	}
}
