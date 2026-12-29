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
	f ?Qst
}




fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}




}
fn par(mut o ?Qst) {
f := fn [mut o] () {
println(gopt(o))
}
f()
}
fn first() {
mut o := ?Qst(Qst{
x: 5
})
println(gopt(o))
}

fn second() {
mut o := ?Qst(Qst{
x: 5
})
par(mut o)
}

fn main() {
first()
println('----')
second()
}
