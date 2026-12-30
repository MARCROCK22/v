import m

fn f() ?m.Box {
	return m.Box{}
}

fn main() {
	o := m.O{}
	println((o.a or { m.Box{k: 7} }).s())
	println((o.b or { m.Box{k: 7} }).s())
	println((f() or { panic("no") }).s())
}
