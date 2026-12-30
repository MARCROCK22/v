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
println(typeof(o).name)
println(typeof(same(o)).name)
}

fn second() {
mut m := {
'k': 3
}
for _, mut o in m {
println(typeof(o).name)
println(typeof(same(o)).name)
}
}

fn main() {
first()
println('----')
second()
}
