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



fn bymut[T](mut x T) string {
	return '${T.name}:${x}'
}


fn par(mut o Qst) {
f := fn [mut o] () {
println(bymut(mut o))
println(o)
}
f()
}
fn first() {
mut o := Qst{
x: 5
}
println(bymut(mut o))
println(o)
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
