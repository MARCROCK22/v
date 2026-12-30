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





fn first() {
mut o := 3
println(two('z', o))
println(two(o, 'z'))
}

fn second() {
mut o := 3
f := fn [mut o] () {
g := fn [mut o] () {
println(two('z', o))
println(two(o, 'z'))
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
