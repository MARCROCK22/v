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
mut c := ?f64(none)
c = o
println(plain(c))
}

fn second() {
mut arr := [?f64(1.5)]
for mut o in arr {
mut c := ?f64(none)
c = o
println(plain(c))
}
}

fn main() {
first()
println('----')
second()
}
