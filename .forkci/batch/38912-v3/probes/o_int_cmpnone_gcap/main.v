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







fn run[T](zz T) {
mut o := zz
f := fn [mut o] () {
println(o == none)
println(o != none)
}
f()
}
fn first() {
mut o := ?int(3)
println(o == none)
println(o != none)
}

fn second() {
run(?int(3))
}

fn main() {
first()
println('----')
second()
}
