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





fn first() {
mut o := {
'a': 1
}
println(dump(o))
println('${dump(o)}')
}

fn second() {
mut arr := [{
'a': 1
}]
for mut o in arr {
println(dump(o))
println('${dump(o)}')
}
}

fn main() {
first()
println('----')
second()
}
