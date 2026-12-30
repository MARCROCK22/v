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
mut o := Id(4)
dump(o)
c := dump(o)
println(c)
}

fn second() {
mut arr := [Id(4)]
for mut o in arr {
dump(o)
c := dump(o)
println(c)
}
}

fn main() {
first()
println('----')
second()
}
