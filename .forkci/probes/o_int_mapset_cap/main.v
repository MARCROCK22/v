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
mut m := map[string]?int{}
m['k'] = o
println(m.len)
if v := m['k'] {
println('some')
}
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
mut m := map[string]?int{}
m['k'] = o
println(m.len)
if v := m['k'] {
println('some')
}
}
f()
}

fn main() {
first()
println('----')
second()
}
