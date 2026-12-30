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
	f ?string
}








struct Hn {
	f string
}








fn first() {
mut o := ?string('ab')
if o != none {
c := dump(o)
println(c)
}
}

fn second() {
mut o := ?string('ab')
f := fn [mut o] () {
if o != none {
c := dump(o)
println(c)
}
}
f()
}

fn main() {
first()
println('----')
second()
}
