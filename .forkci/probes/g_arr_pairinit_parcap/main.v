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

fn pair[T](p Pair[T]) string {
	return T.name
}




struct Hold[T] {
	h T
}





fn par(mut o []int) {
f := fn [mut o] () {
println(pair(Pair{
v: o
}))
}
f()
}
fn first() {
mut o := [1, 2]
println(pair(Pair{
v: o
}))
}

fn second() {
mut o := [1, 2]
par(mut o)
}

fn main() {
first()
println('----')
second()
}
