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






fn same[T](x T) T {
	return x
}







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
c := same(dump(o))
println(c)
println([dump(o)])
}

fn second() {
mut m := {
'k': Ifc(Qst{
x: 5
})
}
for _, mut o in m {
c := same(dump(o))
println(c)
println([dump(o)])
}
}

fn main() {
first()
println('----')
second()
}
