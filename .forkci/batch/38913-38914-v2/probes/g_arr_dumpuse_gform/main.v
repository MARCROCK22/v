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





fn run[T](zz T) {
mut m := {
'k': zz
}
for _, mut o in m {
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
run([1, 2])
}

fn main() {
first()
println('----')
second()
}
