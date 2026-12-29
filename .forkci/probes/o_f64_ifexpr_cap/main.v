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
	f ?f64
}







fn first() {
mut o := ?f64(1.5)
s := if v := o { 'some ' + '${v}' } else { 'none' }
println(s)
}

fn second() {
mut o := ?f64(1.5)
f := fn [mut o] () {
s := if v := o { 'some ' + '${v}' } else { 'none' }
println(s)
}
f()
}

fn main() {
first()
println('----')
second()
}
