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








fn ofmap[K, V](m map[K]V) string {
	return '${K.name},${V.name}:${m}'
}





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
println(ofmap({
'k': dump(o)
}))
}
}
fn first() {
mut o := 3
println(ofmap({
'k': dump(o)
}))
}

fn second() {
run(3)
}

fn main() {
first()
println('----')
second()
}
