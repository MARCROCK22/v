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
mut o := Ifc(Qst{
x: 5
})
dump(o)
c := dump(o)
println(c)
}

fn second() {
mut m := {
'k': Ifc(Qst{
x: 5
})
}
for _, mut o in m {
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
