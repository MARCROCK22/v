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

fn (h Hold[T]) both[U](y U) string {
	return '${T.name},${U.name}:${y}'
}




fn run[T](zz T) {
mut o := zz
f := fn [mut o] () {
println(Hold[string]{}.both(o))
}
f()
}
fn first() {
mut o := 3
println(Hold[string]{}.both(o))
}

fn second() {
run(3)
}

fn main() {
first()
println('----')
second()
}
