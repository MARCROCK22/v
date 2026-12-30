fn work() []string {
	return ['a']
}

fn start() thread []string {
	return spawn work()
}

fn main() {
	direct := spawn work()
	println(direct.wait())
	mut t := start()
	println(t.wait())
	t = start()
	println(t.wait())
	copy := start()
	other := copy
	println(other.wait())
	list := [start(), start()]
	println(list.len)
	for x in list {
		println(x.wait())
	}
	maybe := ?thread []string(start())
	if x := maybe {
		println(x.wait())
	}
	f := fn () thread []string {
		return spawn work()
	}
	g := f()
	println(g.wait())
}
