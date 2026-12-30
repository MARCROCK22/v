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
mut o := Qst{
x: 5
}
println(show(o.x))
println(show(dump(o.x)))
println(show(dump(o).x))
println(same(o).get())
c := same(o)
println(c.get())
println(c.x + 1)
}

fn second() {
mut arr := [Qst{
x: 5
}]
f := fn [mut arr] () {
for mut o in arr {
println(show(o.x))
println(show(dump(o.x)))
println(show(dump(o).x))
println(same(o).get())
c := same(o)
println(c.get())
println(c.x + 1)
}
}
f()
}

fn main() {
first()
println('----')
second()
}
