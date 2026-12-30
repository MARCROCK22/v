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
	f ?Enm
}







fn first() {
mut o := ?Enm(Enm.b)
if v := o {
println('some ' + '${v}')
} else {
println('none')
}
}

fn second() {
mut o := ?Enm(Enm.b)
f := fn [mut o] () {
if v := o {
println('some ' + '${v}')
} else {
println('none')
}
}
f()
}

fn main() {
first()
println('----')
second()
}
