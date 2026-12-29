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
	f ?Enm
}

fn plain(x ?Enm) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?Enm) string {
	return plain(x)
}





fn first() {
mut o := ?Enm(Enm.b)
mut c := ?Enm(none)
c = o
println(plain(c))
}

fn second() {
mut o := ?Enm(Enm.b)
f := fn [mut o] () {
mut c := ?Enm(none)
c = o
println(plain(c))
}
f()
}

fn main() {
first()
println('----')
second()
}
