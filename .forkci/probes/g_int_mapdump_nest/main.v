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





fn first() {
mut o := 3
println(ofmap({
'k': dump(o)
}))
}

fn second() {
mut o := 3
f := fn [mut o] () {
g := fn [mut o] () {
println(ofmap({
'k': dump(o)
}))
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
