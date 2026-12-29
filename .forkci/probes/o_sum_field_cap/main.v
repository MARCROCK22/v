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
h := H{
f: o
}
println(plain(h.f))
}

fn second() {
mut o := ?Sum(Sum(7))
f := fn [mut o] () {
h := H{
f: o
}
println(plain(h.f))
}
f()
}

fn main() {
first()
println('----')
second()
}
