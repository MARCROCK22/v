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













struct Pair[T] {
	v T
}





struct Hold[T] {
	h T
}





fn par(mut o []int) {
f := fn [mut o] () {
println(dump(o).len)
println(dump(o)[0])
println(dump(o) == o)
mut d := dump(o)
d << 7
println(o.len)
println(d)
for x in dump(o) {
println(x)
}
}
f()
}
fn first() {
mut o := [1, 2]
println(dump(o).len)
println(dump(o)[0])
println(dump(o) == o)
mut d := dump(o)
d << 7
println(o.len)
println(d)
for x in dump(o) {
println(x)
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
