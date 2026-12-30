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





fn run[T](mut o T) {
println(dump(o) == o)
println([dump(o)].len)
}
fn first() {
mut o := [1, 2]
println(dump(o) == o)
println([dump(o)].len)
}

fn second() {
mut o := [1, 2]
run(mut o)
}

fn main() {
first()
println('----')
second()
}
