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
mut o := 3
// vfmt off
println(show(dump((o))))
// vfmt on
}

fn second() {
mut m := {
'k': 3
}
for _, mut o in m {
// vfmt off
println(show(dump((o))))
// vfmt on
}
}

fn main() {
first()
println('----')
second()
}
