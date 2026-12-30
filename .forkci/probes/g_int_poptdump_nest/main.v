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




fn po(x ?int) string {
	return if v := x { v.str() } else { 'none' }
}

fn first() {
mut o := 3
println(po(dump(o)))
}

fn second() {
mut o := 3
f := fn [mut o] () {
g := fn [mut o] () {
println(po(dump(o)))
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
