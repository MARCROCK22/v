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

fn pair[T](p Pair[T]) string {
	return T.name
}




struct Hold[T] {
	h T
}





fn run[T](zz T) {
mut m := {
'k': zz
}
for _, mut o in m {
println(pair(Pair{
v: o
}))
}
}
fn first() {
mut o := 3
println(pair(Pair{
v: o
}))
}

fn second() {
run(3)
}

fn main() {
first()
println('----')
second()
}
