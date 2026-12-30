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

fn (h Hold[T]) both[U](y U) string {
	return '${T.name},${U.name}:${y}'
}




fn par(mut o []int) {
f := fn [mut o] () {
println(Hold[string]{}.both(o))
}
f()
}
fn first() {
mut o := [1, 2]
println(Hold[string]{}.both(o))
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
