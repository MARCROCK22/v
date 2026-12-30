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





fn par(mut o Qst) {
f := fn [mut o] () {
mut c := same(o)
c.x = 8
println(o.x)
o.x = 9
println(show(o))
println(c.x)
}
f()
}
fn first() {
mut o := Qst{
x: 5
}
mut c := same(o)
c.x = 8
println(o.x)
o.x = 9
println(show(o))
println(c.x)
}

fn second() {
mut o := Qst{
x: 5
}
par(mut o)
}

fn main() {
first()
println('----')
second()
}
