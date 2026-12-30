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
mut o := 3
c := same(dump(o))
println(c)
println([dump(o)])
}

fn second() {
mut o := 3
f := fn [mut o] () {
g := fn [mut o] () {
c := same(dump(o))
println(c)
println([dump(o)])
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
