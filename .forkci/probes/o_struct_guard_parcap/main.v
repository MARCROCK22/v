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
	f ?Qst
}








}
fn par(mut o ?Qst) {
f := fn [mut o] () {
if v := o {
println('some ' + '${v.x}')
} else {
println('none')
}
}
f()
}
fn first() {
mut o := ?Qst(Qst{
x: 5
})
if v := o {
println('some ' + '${v.x}')
} else {
println('none')
}
}

fn second() {
mut o := ?Qst(Qst{
x: 5
})
par(mut o)
}

fn main() {
first()
println('----')
second()
}
