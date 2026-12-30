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
mut arr := [?int(3)]
for mut o in arr {
if o != none {
println(gopt(o))
}
}
}

fn main() {
first()
println('----')
second()
}
