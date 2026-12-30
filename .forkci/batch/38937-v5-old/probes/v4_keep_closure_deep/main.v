import m

fn main() {
	size := 'mine'
	o := m.Outer{}
	println('${o.b.m.i.a} ${o.b.m.i.b} ${o.b.cb()} ${size}')
}
