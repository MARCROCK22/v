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
	f ?Qst
}

fn plain(x ?Qst) string {
	return if v := x { 'some ' + '${v.x}' } else { 'none' }
}

fn (b Box) plain(x ?Qst) string {
	return plain(x)
}






fn change(mut x ?Qst) {
	x = Qst{
x: 6
}
}
fn par(mut o ?Qst) {
f := fn [mut o] () {
change(mut o)
println(plain(o))
}
f()
}
fn first() {
mut o := ?Qst(Qst{
x: 5
})
change(mut o)
println(plain(o))
}

fn second() {
mut o := ?Qst(Qst{
x: 5
})
par(mut o)
}

fn main() {
first()
println('----')
second()
}
