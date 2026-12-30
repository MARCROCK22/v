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
mut o := Sum(7)
println(dump(o))
println('${dump(o)}')
}

fn second() {
mut m := {
'k': Sum(7)
}
for _, mut o in m {
println(dump(o))
println('${dump(o)}')
}
}

fn main() {
first()
println('----')
second()
}
