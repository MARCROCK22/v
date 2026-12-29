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








struct Hn {
	f int
}

fn gshow[T](x T) string {
	return '${T.name}:${x}'
}







fn run[T](zz T) {
mut o := zz
f := fn [mut o] () {
if o == none {
println(0)
} else {
println(gshow(o))
}
}
f()
}
fn first() {
mut o := ?int(3)
if o == none {
println(0)
} else {
println(gshow(o))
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
