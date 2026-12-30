import m



fn main() {
	a := []m.Box{len: 2}
	println(a[1].s())
	b := [2]m.Box{}
	println(b[1].s())
	c := [m.Box{}, m.Box{k: 1}]
	println(c[1].s())
	mut d := []m.Box{}
	d << m.Box{}
	println(d[0].s())
	e := []m.Box{len: 2, init: m.Box{k: index}}
	println(e[1].s())
	f := [2]m.Box{init: m.Box{k: index}}
	println(f[1].s())
}
