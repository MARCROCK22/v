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





fn run[T](zz T) {
mut m := {
'k': zz
}
for _, mut o in m {
println(show(o[0]))
println(show(dump(o)[1]))
println(same(o)[0])
println(show(o[..1]))
for x in same(o) {
println(show(x))
}
}
}
fn first() {
mut o := [1, 2]
println(show(o[0]))
println(show(dump(o)[1]))
println(same(o)[0])
println(show(o[..1]))
for x in same(o) {
println(show(x))
}
}

fn second() {
run([1, 2])
}

fn main() {
first()
println('----')
second()
}
