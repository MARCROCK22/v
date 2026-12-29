module main

struct Qst {
mut:
	x int
}

fn (q Qst) get() int {
	return q.x
}

interface Ifc {
	get() int
}

type Sum = int | string
type Id = int
type Fun = fn () int

enum Enm {
	a
	b
}

struct Box {}





struct H {
	f ?Ifc
}

fn plain(x ?Ifc) string {
	return if v := x { 'some ' + '${v.get()}' } else { 'none' }
}

fn (b Box) plain(x ?Ifc) string {
	return plain(x)
}





fn first() {
mut o := ?Ifc(Ifc(Qst{
x: 5
}))
h := H{
f: o
}
println(plain(h.f))
}

fn second() {
mut o := ?Ifc(Ifc(Qst{
x: 5
}))
f := fn [mut o] () {
h := H{
f: o
}
println(plain(h.f))
}
f()
}

fn main() {
first()
println('----')
second()
}
