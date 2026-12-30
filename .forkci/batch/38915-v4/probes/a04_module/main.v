module main

import lib

type Mine = int
type MineHolder = lib.Holder[Mine]
type LibIdHolder = lib.Holder[lib.Id]
type Same = lib.IdHolder

fn main() {
	h := lib.IdHolder{
		value: 1
	}
	println(h.name())
	println(h.get())
	println(h.names(true))
	println(h.names[bool](true))
	println(h.own())
	m := MineHolder{
		value: 2
	}
	println(m.name())
	println(m.names(true))
	println(m.names[bool](true))
	l := LibIdHolder{}
	println(l.name())
	println(l.names(true))
	s := Same{}
	println(s.name())
	println(s.own())
	println(lib.from_lib())
}
