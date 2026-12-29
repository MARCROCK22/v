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







struct Pair[T] {
	v T
}


fn (b Box) show[T](x T) string {
	return '${T.name}:${x}'
}



struct Hold[T] {
	h T
}




fn first() {
mut o := Ifc(Qst{
x: 5
})
if o is Qst {
println(show(o))
println(show(same(o).x))
}
}

fn second() {
mut o := Ifc(Qst{
x: 5
})
f := fn [mut o] () {
g := fn [mut o] () {
if o is Qst {
println(show(o))
println(show(same(o).x))
}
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
