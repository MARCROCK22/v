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
println(Box{}.show(dump(o)))
}
f()
}
fn first() {
mut o := &Qst{
x: 5
}
println(Box{}.show(dump(o)))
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
