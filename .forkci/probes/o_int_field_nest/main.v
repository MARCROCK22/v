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

fn plain(x ?int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?int) string {
	return plain(x)
}





fn first() {
mut o := ?int(3)
h := H{
f: o
}
println(plain(h.f))
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
g := fn [mut o] () {
h := H{
f: o
}
println(plain(h.f))
}
g()
}
f()
}

fn main() {
first()
println('----')
second()
}
