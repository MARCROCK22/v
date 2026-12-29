module main

import m


fn main() {
	a := []m.Box{len: 1}
	println(a[0].n)
	b := [2]m.Box{}
	println(b[1].n)
	c := [m.Box{}, m.Box{k: 1}]
	println(c[1].n)
	d := {"a": m.Box{}}
	println(d["a"].n)
	e := &m.Box{}
	println(e.n)
	println(d["zz"].n)
}
