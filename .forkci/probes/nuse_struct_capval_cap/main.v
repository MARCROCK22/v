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

fn plain(x ?Qst) string {
	return if v := x { 'some ' + '${v.x}' } else { 'none' }
}

fn (b Box) plain(x ?Qst) string {
	return plain(x)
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
g := fn [o] () string {
return plain(o)
}
println(g())
}
}

fn second() {
mut o := ?Qst(Qst{
x: 5
})
f := fn [mut o] () {
if o != none {
g := fn [o] () string {
return plain(o)
}
println(g())
}
}
f()
}

fn main() {
first()
println('----')
second()
}
