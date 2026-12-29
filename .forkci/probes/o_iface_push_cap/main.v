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
mut a := []?Ifc{}
a << o
println(plain(a[0]))
}

fn second() {
mut o := ?Ifc(Ifc(Qst{
x: 5
}))
f := fn [mut o] () {
mut a := []?Ifc{}
a << o
println(plain(a[0]))
}
f()
}

fn main() {
first()
println('----')
second()
}
