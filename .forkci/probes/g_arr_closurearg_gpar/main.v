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








struct Pair[T] {
	v T
}


fn (b Box) show[T](x T) string {
	return '${T.name}:${x}'
}



struct Hold[T] {
	h T
}




fn run[T](mut o T) {
g := fn [o] () string {
return show(o)
}
println(g())
}
fn first() {
mut o := [1, 2]
g := fn [o] () string {
return show(o)
}
println(g())
}

fn second() {
mut o := [1, 2]
run(mut o)
}

fn main() {
first()
println('----')
second()
}
