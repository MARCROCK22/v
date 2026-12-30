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
mut o := 3
f := fn [mut o] () {
g := fn [mut o] () {
println(dump(o) == o)
println([dump(o)].len)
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
