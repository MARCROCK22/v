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
	f ?[2]int
}



fn val(v [2]int) string {
	return '${v}'
}




fn first() {
mut o := ?[2]int([1, 2]!)
if o != none {
println(val(o))
}
}

fn second() {
mut o := ?[2]int([1, 2]!)
f := fn [mut o] () {
if o != none {
println(val(o))
}
}
f()
}

fn main() {
first()
println('----')
second()
}
