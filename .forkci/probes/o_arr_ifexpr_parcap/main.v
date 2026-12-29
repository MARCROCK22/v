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
	f ?[]int
}








fn par(mut o ?[]int) {
f := fn [mut o] () {
s := if v := o { 'some ' + '${v}' } else { 'none' }
println(s)
}
f()
}
fn first() {
mut o := ?[]int([1, 2])
s := if v := o { 'some ' + '${v}' } else { 'none' }
println(s)
}

fn second() {
mut o := ?[]int([1, 2])
par(mut o)
}

fn main() {
first()
println('----')
second()
}
