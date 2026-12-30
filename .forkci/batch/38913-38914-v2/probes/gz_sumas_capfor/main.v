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





fn first() {
mut o := Sum(7)
println(show(o as int))
}

fn second() {
mut arr := [Sum(7)]
f := fn [mut arr] () {
for mut o in arr {
println(show(o as int))
}
}
f()
}

fn main() {
first()
println('----')
second()
}
