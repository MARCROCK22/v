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
	f ?string
}








struct Hn {
	f string
}








fn first() {
mut o := ?string('ab')
if o != none {
c := dump(o)
println(c)
}
}

fn second() {
mut arr := [?string('ab')]
for mut o in arr {
if o != none {
c := dump(o)
println(c)
}
}
}

fn main() {
first()
println('----')
second()
}
