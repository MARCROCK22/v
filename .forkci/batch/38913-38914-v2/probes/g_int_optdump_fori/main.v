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









fn opt[T](x ?T) string {
	return T.name
}




struct Pair[T] {
	v T
}





struct Hold[T] {
	h T
}





fn first() {
mut o := 3
println(opt(dump(o)))
}

fn second() {
mut arr := [3]
for _, mut o in arr {
println(opt(dump(o)))
}
}

fn main() {
first()
println('----')
second()
}
