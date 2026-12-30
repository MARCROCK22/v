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
if v := o {
println('some ' + '${v}')
} else {
println('none')
}
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
g := fn [mut o] () {
if v := o {
println('some ' + '${v}')
} else {
println('none')
}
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
