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





struct H {
	f ?int
}





fn gany[T](_ T) string {
	return T.name
}


fn first() {
mut o := ?int(3)
println(gany(o))
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
g := fn [mut o] () {
println(gany(o))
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
