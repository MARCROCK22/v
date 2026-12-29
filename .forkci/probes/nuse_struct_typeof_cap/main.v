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





fn gany[T](_ T) string {
	return T.name
}



}

struct Hn {
	f Qst
}








fn first() {
mut o := ?Qst(Qst{
x: 5
})
if o != none {
println(typeof(o).name)
println(gany(o))
}
}

fn second() {
mut o := ?Qst(Qst{
x: 5
})
f := fn [mut o] () {
if o != none {
println(typeof(o).name)
println(gany(o))
}
}
f()
}

fn main() {
first()
println('----')
second()
}
