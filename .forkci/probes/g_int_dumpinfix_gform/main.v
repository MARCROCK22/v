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
println(dump(o) == o)
println([dump(o)].len)
}
}
fn first() {
mut o := 3
println(dump(o) == o)
println([dump(o)].len)
}

fn second() {
run(3)
}

fn main() {
first()
println('----')
second()
}
