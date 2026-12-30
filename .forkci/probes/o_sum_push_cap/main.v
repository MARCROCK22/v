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



fn ss(v Sum) string {
	return match v {
		int { 'i${v}' }
		string { 's${v}' }
	}
}


struct H {
	f ?Sum
}

fn plain(x ?Sum) string {
	return if v := x { 'some ' + ss(v) } else { 'none' }
}

fn (b Box) plain(x ?Sum) string {
	return plain(x)
}





fn first() {
mut o := ?Sum(Sum(7))
mut a := []?Sum{}
a << o
println(plain(a[0]))
}

fn second() {
mut o := ?Sum(Sum(7))
f := fn [mut o] () {
mut a := []?Sum{}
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
