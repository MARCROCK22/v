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
	f ?int
}




fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}




struct Hn {
	f int
}








fn first() {
mut o := ?int(3)
if o != none {
println(gopt(o))
}
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
g := fn [mut o] () {
if o != none {
println(gopt(o))
}
}
g()
}
f()
}

fn main() {
first()
println('----')
second()
}
