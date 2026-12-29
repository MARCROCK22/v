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
	f ?Sum
}








struct Hn {
	f Sum
}








fn first() {
mut o := ?Sum(Sum(7))
if o != none {
if o is int {
println(o + 1)
}
match o {
int { println('i${o}') }
string { println('s') }
}
}
}

fn second() {
mut o := ?Sum(Sum(7))
f := fn [mut o] () {
if o != none {
if o is int {
println(o + 1)
}
match o {
int { println('i${o}') }
string { println('s') }
}
}
}
f()
}

fn main() {
first()
println('----')
second()
}
