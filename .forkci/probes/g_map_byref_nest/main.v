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


fn byref[T](x &T) string {
	return '${T.name}:${*x}'
}



fn first() {
mut o := {
'a': 1
}
println(byref(&o))
}

fn second() {
mut o := {
'a': 1
}
f := fn [mut o] () {
g := fn [mut o] () {
println(byref(&o))
}
g()
}
f()
}

fn main() {
first()
println('----')
second()
}
