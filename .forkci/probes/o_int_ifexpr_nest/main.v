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
s := if v := o { 'some ' + '${v}' } else { 'none' }
println(s)
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
g := fn [mut o] () {
s := if v := o { 'some ' + '${v}' } else { 'none' }
println(s)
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
