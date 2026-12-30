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





struct H {
	f ?int
}

fn plain(x ?int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?int) string {
	return plain(x)
}




fn many(xs ...?int) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn first() {
mut o := ?int(3)
println(many(o, o))
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
println(many(o, o))
}
f()
}

fn main() {
first()
println('----')
second()
}
