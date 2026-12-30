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

fn elems[T](x []T) string {
	return '${T.name}:${x}'
}






struct Pair[T] {
	v T
}


fn (b Box) show[T](x T) string {
	return '${T.name}:${x}'
}

fn (b Box) elems[T](x []T) string {
	return '${T.name}:${x}'
}


struct Hold[T] {
	h T
}





fn run[T](zz T) {
mut m := {
'k': zz
}
for _, mut o in m {
mut c := same(o)
c.x = 8
println(o.x)
println(show(o))
mut d := dump(o)
d.x = 9
println(o.x)
println(show(d))
println(elems([o]))
}
}
fn first() {
mut o := &Qst{
x: 5
}
mut c := same(o)
c.x = 8
println(o.x)
println(show(o))
mut d := dump(o)
d.x = 9
println(o.x)
println(show(d))
println(elems([o]))
}

fn second() {
run(&Qst{
x: 5
})
}

fn main() {
first()
println('----')
second()
}
