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
	f ?[2]int
}

fn plain(x ?[2]int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?[2]int) string {
	return plain(x)
}





fn first() {
mut o := ?[2]int([1, 2]!)
h := H{
f: o
}
println(plain(h.f))
}

fn second() {
mut o := ?[2]int([1, 2]!)
f := fn [mut o] () {
h := H{
f: o
}
println(plain(h.f))
}
f()
}

fn main() {
first()
println('----')
second()
}
