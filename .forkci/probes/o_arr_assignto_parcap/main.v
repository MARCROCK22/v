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
	f ?[]int
}

fn plain(x ?[]int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?[]int) string {
	return plain(x)
}






fn par(mut o ?[]int) {
f := fn [mut o] () {
mut c := ?[]int(none)
c = o
println(plain(c))
}
f()
}
fn first() {
mut o := ?[]int([1, 2])
mut c := ?[]int(none)
c = o
println(plain(c))
}

fn second() {
mut o := ?[]int([1, 2])
par(mut o)
}

fn main() {
first()
println('----')
second()
}
