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







fn first() {
mut o := ?Sum(Sum(7))
if v := o {
println('some ' + ss(v))
} else {
println('none')
}
}

fn second() {
mut o := ?Sum(Sum(7))
f := fn [mut o] () {
if v := o {
println('some ' + ss(v))
} else {
println('none')
}
}
f()
}

fn main() {
first()
println('----')
second()
}
