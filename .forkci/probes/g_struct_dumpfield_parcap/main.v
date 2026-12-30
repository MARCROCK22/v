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













struct Pair[T] {
	v T
}





struct Hold[T] {
	h T
}





fn par(mut o Qst) {
f := fn [mut o] () {
println(dump(o).x)
println(dump(o).get())
mut d := dump(o)
d.x = 7
println(o.x)
println(d.x)
}
f()
}
fn first() {
mut o := Qst{
x: 5
}
println(dump(o).x)
println(dump(o).get())
mut d := dump(o)
d.x = 7
println(o.x)
println(d.x)
}

fn second() {
mut o := Qst{
x: 5
}
par(mut o)
}

fn main() {
first()
println('----')
second()
}
