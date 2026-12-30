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







fn elems[T](x []T) string {
	return '${T.name}:${x}'
}






struct Pair[T] {
	v T
}



fn (b Box) elems[T](x []T) string {
	return '${T.name}:${x}'
}


struct Hold[T] {
	h T
}





fn run[T](zz T) {
mut m := {
'k': zz
}
for _, mut o in m {
a := [dump(o)]
println(elems(a))
println(a)
}
}
fn first() {
mut o := 3
a := [dump(o)]
println(elems(a))
println(a)
}

fn second() {
run(3)
}

fn main() {
first()
println('----')
second()
}
