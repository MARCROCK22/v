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
	f ?Ifc
}








struct Hn {
	f Ifc
}








fn first() {
mut o := ?Ifc(Ifc(Qst{
x: 5
}))
if o != none {
println(o.get())
}
}

fn second() {
mut arr := [?Ifc(Ifc(Qst{
x: 5
}))]
for mut o in arr {
if o != none {
println(o.get())
}
}
}

fn main() {
first()
println('----')
second()
}
