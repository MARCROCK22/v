import m



fn main() {
	size := 'mine'
	a := []m.Box{len: 2}
	println(a[1].s())
	b := [2]m.Box{}
	println(b[1].s())
	mut c := []m.Box{}
	c << m.Box{}
	println(c[0].s())
	println(size)
}
