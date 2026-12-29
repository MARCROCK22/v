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
if mut v := o {
println('some ' + '${v}')
}
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
if mut v := o {
println('some ' + '${v}')
}
}
f()
}

fn main() {
first()
println('----')
second()
}
