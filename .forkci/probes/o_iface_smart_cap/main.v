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



fn val(v Ifc) string {
	return '${v.get()}'
}




fn first() {
mut o := ?Ifc(Ifc(Qst{
x: 5
}))
if o != none {
println(val(o))
}
}

fn second() {
mut o := ?Ifc(Ifc(Qst{
x: 5
}))
f := fn [mut o] () {
if o != none {
println(val(o))
}
}
f()
}

fn main() {
first()
println('----')
second()
}
