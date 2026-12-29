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



fn val(v Qst) string {
	return '${v.x}'
}





}

struct Hn {
	f Qst
}



fn gelems[T](x []T) string {
	return '${T.name}:${x.len}' + val(x[0])
}





fn (b Box) val(x Qst) string {
	return val(x)
}
fn par(mut o ?Qst) {
if o != none {
println(gelems([o]))
}
}
fn first() {
mut o := ?Qst(Qst{
x: 5
})
if o != none {
println(gelems([o]))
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
