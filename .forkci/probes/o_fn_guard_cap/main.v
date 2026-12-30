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
if v := o {
println('some ' + '${v()}')
} else {
println('none')
}
}

fn second() {
mut o := ?Fun(Fun(seven))
f := fn [mut o] () {
if v := o {
println('some ' + '${v()}')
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
