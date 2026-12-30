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





fn run[T](mut o T) {
println(same(same(o)))
println([same(o)])
}
fn first() {
mut o := [1, 2]
println(same(same(o)))
println([same(o)])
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
