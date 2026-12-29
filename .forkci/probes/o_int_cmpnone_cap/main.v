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







fn first() {
mut o := ?int(3)
println(o == none)
println(o != none)
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
println(o == none)
println(o != none)
}
f()
}

fn main() {
first()
println('----')
second()
}
