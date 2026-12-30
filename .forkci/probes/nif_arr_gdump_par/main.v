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
	f ?[]int
}









struct Hn {
	f []int
}

fn gshow[T](x T) string {
	return '${T.name}:${x}'
}







fn par(mut o ?[]int) {
if o != none {
println(gshow(dump(o)))
}
}
fn first() {
mut o := ?[]int([1, 2])
if o != none {
println(gshow(dump(o)))
}
}

fn second() {
mut o := ?[]int([1, 2])
par(mut o)
}

fn main() {
first()
println('----')
second()
}
