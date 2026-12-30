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
mut o := Ifc(Qst{
x: 5
})
// vfmt off
println(show((o)))
// vfmt on
}

fn second() {
mut m := {
'k': Ifc(Qst{
x: 5
})
}
for _, mut o in m {
// vfmt off
println(show((o)))
// vfmt on
}
}

fn main() {
first()
println('----')
second()
}
