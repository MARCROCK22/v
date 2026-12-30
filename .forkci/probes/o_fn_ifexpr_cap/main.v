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

fn seven() int {
	return 7
}




struct H {
	f ?Fun
}







fn first() {
mut o := ?Fun(Fun(seven))
s := if v := o { 'some ' + '${v()}' } else { 'none' }
println(s)
}

fn second() {
mut o := ?Fun(Fun(seven))
f := fn [mut o] () {
s := if v := o { 'some ' + '${v()}' } else { 'none' }
println(s)
}
f()
}

fn main() {
first()
println('----')
second()
}
