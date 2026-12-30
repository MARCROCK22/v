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





fn run[T](zz T) {
mut o := zz
f := fn [mut o] () {
h := H{
f: o
}
println(plain(h.f))
}
f()
}
fn first() {
mut o := ?int(3)
h := H{
f: o
}
println(plain(h.f))
}

fn second() {
run(?int(3))
}

fn main() {
first()
println('----')
second()
}
