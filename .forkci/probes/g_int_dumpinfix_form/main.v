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
mut o := 3
println(dump(o) == o)
println([dump(o)].len)
}

fn second() {
mut m := {
'k': 3
}
for _, mut o in m {
println(dump(o) == o)
println([dump(o)].len)
}
}

fn main() {
first()
println('----')
second()
}
