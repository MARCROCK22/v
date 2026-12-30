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





fn run[T](zz T) {
mut m := {
'k': zz
}
for _, mut o in m {
dump(o)
c := dump(o)
println(c)
}
}
fn first() {
mut o := 3
dump(o)
c := dump(o)
println(c)
}

fn second() {
run(3)
}

fn main() {
first()
println('----')
second()
}
