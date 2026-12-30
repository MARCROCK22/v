import m

const boxed = m.Get(m.Mode.on)

struct Own {
mut:
	g m.Get = m.Mode.on
}

fn give(k int) m.Get {
	if k == 0 {
		return m.Mode.on
	}
	if k == 1 {
		return m.c_num
	}
	return m.pair().point
}

fn main() {
	n := m.Num(3)
	mode := m.Mode.on
	mut list := [m.Get(n), m.Mode.on]
	list << mode
	list << m.c_mode
	mut own := Own{}
	a := own.g.get()
	own.g = m.c_num
	println(list.map(it.get()))
	println([a, own.g.get(), boxed.get(), m.use(mode), m.use(m.c_num), m.use(m.pair().point), m.use_ref(m.Mode.on)])
	println([give(0).get(), give(1).get(), give(2).get()])
}
