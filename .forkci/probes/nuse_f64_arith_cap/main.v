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
	f ?f64
}








struct Hn {
	f f64
}

fn gshow[T](x T) string {
	return '${T.name}:${x}'
}







fn first() {
mut o := ?f64(1.5)
if o != none {
println('${o + o}')
println(gshow(o * o))
}
}

fn second() {
mut o := ?f64(1.5)
f := fn [mut o] () {
if o != none {
println('${o + o}')
println(gshow(o * o))
}
}
f()
}

fn main() {
first()
println('----')
second()
}
