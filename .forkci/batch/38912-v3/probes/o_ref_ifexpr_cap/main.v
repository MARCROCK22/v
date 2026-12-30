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
	f ?&Qst
}







fn first() {
mut o := ?&Qst(&Qst{
x: 5
})
s := if v := o { 'some ' + '${v.x}' } else { 'none' }
println(s)
}

fn second() {
mut o := ?&Qst(&Qst{
x: 5
})
f := fn [mut o] () {
s := if v := o { 'some ' + '${v.x}' } else { 'none' }
println(s)
}
f()
}

fn main() {
first()
println('----')
second()
}
