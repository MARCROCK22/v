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





fn first() {
mut o := ?int(3)
println(dump(o))
println('${dump(o)}')
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
println(dump(o))
println('${dump(o)}')
}
f()
}

fn main() {
first()
println('----')
second()
}
