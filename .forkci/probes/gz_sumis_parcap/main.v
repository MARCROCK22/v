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





fn show[T](x T) string {
	return '${T.name}:${x}'
}

fn same[T](x T) T {
	return x
}

fn elems[T](x []T) string {
	return '${T.name}:${x}'
}






struct Pair[T] {
	v T
}


fn (b Box) show[T](x T) string {
	return '${T.name}:${x}'
}

fn (b Box) elems[T](x []T) string {
	return '${T.name}:${x}'
}


struct Hold[T] {
	h T
}





fn par(mut o Sum) {
f := fn [mut o] () {
if o is int {
println(show(o))
println(show(dump(o)))
println(elems([o]))
c := same(o)
println(c + 1)
}
}
f()
}
fn first() {
mut o := Sum(7)
if o is int {
println(show(o))
println(show(dump(o)))
println(elems([o]))
c := same(o)
println(c + 1)
}
}

fn second() {
mut o := Sum(7)
par(mut o)
}

fn main() {
first()
println('----')
second()
}
