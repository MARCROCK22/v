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







fn elems[T](x []T) string {
	return '${T.name}:${x}'
}






struct Pair[T] {
	v T
}



fn (b Box) elems[T](x []T) string {
	return '${T.name}:${x}'
}


struct Hold[T] {
	h T
}





fn par(mut o map[string]int) {
println(elems([dump(o)]))
}
fn first() {
mut o := {
'a': 1
}
println(elems([dump(o)]))
}

fn second() {
mut o := {
'a': 1
}
par(mut o)
}

fn main() {
first()
println('----')
second()
}
