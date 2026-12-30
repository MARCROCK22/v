import m

fn main() {
	x := m.get(0) or {
		b := m.Box{}
		println('${b.v} ${err.msg()}')
		0
	}
	println(x)
}
