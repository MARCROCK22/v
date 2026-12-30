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



fn val(v &Qst) string {
	return '${v.x}'
}





struct Hn {
	f &Qst
}








fn (b Box) val(x &Qst) string {
	return val(x)
}
fn first() {
mut o := ?&Qst(&Qst{
x: 5
})
if o != none {
h := Hn{
f: o
}
println(val(h.f))
}
}

fn second() {
mut o := ?&Qst(&Qst{
x: 5
})
f := fn [mut o] () {
if o != none {
h := Hn{
f: o
}
println(val(h.f))
}
}
f()
}

fn main() {
first()
println('----')
second()
}
