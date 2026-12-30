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





fn par(mut o []int) {
f := fn [mut o] () {
println(show(o[0]))
println(show(dump(o)[1]))
println(same(o)[0])
println(show(o[..1]))
for x in same(o) {
println(show(x))
}
}
f()
}
fn first() {
mut o := [1, 2]
println(show(o[0]))
println(show(dump(o)[1]))
println(same(o)[0])
println(show(o[..1]))
for x in same(o) {
println(show(x))
}
}

fn second() {
mut o := [1, 2]
par(mut o)
}

fn main() {
first()
println('----')
second()
}
