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












fn list[T](x ...T) string {
	return '${T.name}:${x}'
}

struct Pair[T] {
	v T
}





struct Hold[T] {
	h T
}





fn par(mut o map[string]int) {
println(list(o, o))
}
fn first() {
mut o := {
'a': 1
}
println(list(o, o))
}

fn second() {
mut o := {
'a': 1
}
par(mut o)
}

fn main() {
first()
println('----')
second()
}
