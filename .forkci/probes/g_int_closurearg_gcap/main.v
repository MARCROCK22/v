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





fn run[T](zz T) {
mut o := zz
f := fn [mut o] () {
g := fn [o] () string {
return show(o)
}
println(g())
}
f()
}
fn first() {
mut o := 3
g := fn [o] () string {
return show(o)
}
println(g())
}

fn second() {
run(3)
}

fn main() {
first()
println('----')
second()
}
