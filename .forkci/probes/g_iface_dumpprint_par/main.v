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





fn par(mut o Ifc) {
println(dump(o))
println('${dump(o)}')
}
fn first() {
mut o := Ifc(Qst{
x: 5
})
println(dump(o))
println('${dump(o)}')
}

fn second() {
mut o := Ifc(Qst{
x: 5
})
par(mut o)
}

fn main() {
first()
println('----')
second()
}
