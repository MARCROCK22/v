import m

fn look(j m.Json) {
	if j is m.Obj {
		println('${j.list.len} ${j.nums} ${j.name} ${j.opt or { 0 }} ${j.keys} ${j.fixed} ${j.part.x} ${j.ref.x} ${j.level} ${j.call()}')
	} else {
		println("no obj")
	}
}

fn main() {
	mut i := m.Item{}
	look(i.j)
	look(m.Json{})
	i.j = 5
	println(i.j is int)
}
