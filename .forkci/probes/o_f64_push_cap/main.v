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
	f ?f64
}

fn plain(x ?f64) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?f64) string {
	return plain(x)
}





fn first() {
mut o := ?f64(1.5)
mut a := []?f64{}
a << o
println(plain(a[0]))
}

fn second() {
mut o := ?f64(1.5)
f := fn [mut o] () {
mut a := []?f64{}
a << o
println(plain(a[0]))
}
f()
}

fn main() {
first()
println('----')
second()
}
