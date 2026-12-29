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








}

struct Hn {
	f Qst
}

fn gshow[T](x T) string {
	return '${T.name}:${x}'
}







fn par(mut o ?Qst) {
f := fn [mut o] () {
s := if o != none { gshow(o) } else { 'none' }
println(s)
}
f()
}
fn first() {
mut o := ?Qst(Qst{
x: 5
})
s := if o != none { gshow(o) } else { 'none' }
println(s)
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
