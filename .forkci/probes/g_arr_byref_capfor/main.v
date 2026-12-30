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


fn byref[T](x &T) string {
	return '${T.name}:${*x}'
}



fn first() {
mut o := [1, 2]
println(byref(&o))
}

fn second() {
mut arr := [[1, 2]]
f := fn [mut arr] () {
for mut o in arr {
println(byref(&o))
}
}
f()
}

fn main() {
first()
println('----')
second()
}
