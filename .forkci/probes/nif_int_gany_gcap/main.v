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





fn gany[T](_ T) string {
	return T.name
}



struct Hn {
	f int
}








fn run[T](zz T) {
mut o := zz
f := fn [mut o] () {
if o != none {
println(gany(o))
}
}
f()
}
fn first() {
mut o := ?int(3)
if o != none {
println(gany(o))
}
}

fn second() {
run(?int(3))
}

fn main() {
first()
println('----')
second()
}
