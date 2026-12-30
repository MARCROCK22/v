module main

import lib

type Id = int

fn name[U](u U) string { return U.name }
fn main() {
	b := lib.Box[Id]{ value: 1 }
	t := lib.Box[lib.Tag]{ value: 'x' }
	println(b.names(b.value) + ' ' + b.names(b.get()) + ' ' + b.names(b.size) + ' ' + b.names(b.len()) + ' ' + b.names(t.get()))
	println(t.names(t.value) + ' ' + t.names(t.get()) + ' ' + t.names(b.get()) + ' ' + t.names(lib.Size(1)))
	println(lib.name(b.get()) + ' ' + lib.name(b.size) + ' ' + lib.name(t.get()) + ' ' + name(b.len()) + ' ' + name(t.value) + ' ' + name(b.value))
	println(lib.name(lib.id(b.get())) + ' ' + name(lib.id(t.get())) + ' ' + lib.name(lib.mk(b.get()).value) + ' ' + lib.mk(t.get()).names(b.get()))
	println(b.own())
	println(t.own())
}
