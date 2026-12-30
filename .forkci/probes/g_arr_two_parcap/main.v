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











fn two[T, U](x T, y U) string {
	return '${T.name},${U.name}:${x},${y}'
}


struct Pair[T] {
	v T
}




fn (b Box) two[T, U](x T, y U) string {
	return '${T.name},${U.name}:${x},${y}'
}

struct Hold[T] {
	h T
}





fn par(mut o []int) {
f := fn [mut o] () {
println(two('z', o))
println(two(o, 'z'))
}
f()
}
fn first() {
mut o := [1, 2]
println(two('z', o))
println(two(o, 'z'))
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
