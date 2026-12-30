import m

fn main() {
	size := 'mine'
	b := m.Box{}
	i := b.i or { panic('none') }
	println("${i.a} ${i.b}")
	println(size)
}
