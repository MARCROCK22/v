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

fn seven() int {
	return 7
}




struct H {
	f ?Fun
}

fn plain(x ?Fun) string {
	return if v := x { 'some ' + '${v()}' } else { 'none' }
}

fn (b Box) plain(x ?Fun) string {
	return plain(x)
}





fn first() {
mut o := ?Fun(Fun(seven))
mut a := []?Fun{}
a << o
println(plain(a[0]))
}

fn second() {
mut o := ?Fun(Fun(seven))
f := fn [mut o] () {
mut a := []?Fun{}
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
