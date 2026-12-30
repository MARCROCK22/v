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

fn same[T](x T) T {
	return x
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
c := if same(o) == o { same(o) } else { o }
println(show(c))
}

fn second() {
mut m := {
'k': 3
}
for _, mut o in m {
c := if same(o) == o { same(o) } else { o }
println(show(c))
}
}

fn main() {
first()
println('----')
second()
}
