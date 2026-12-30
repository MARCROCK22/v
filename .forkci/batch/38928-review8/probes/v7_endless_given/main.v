import m

fn look(j m.Json) {
	if j is m.Obj {
		println('${j.list.len} ${j.nums}')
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
	look(m.Obj{
		list: [m.Json(3), m.Obj{}]
	})
}
