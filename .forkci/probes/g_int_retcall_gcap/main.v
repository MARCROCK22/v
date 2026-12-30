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





fn run[T](zz T) {
mut o := zz
f := fn [mut o] () {
println(same(same(o)))
println([same(o)])
}
f()
}
fn first() {
mut o := 3
println(same(same(o)))
println([same(o)])
}

fn second() {
run(3)
}

fn main() {
first()
println('----')
second()
}
