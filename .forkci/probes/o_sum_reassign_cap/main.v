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
o = Sum('z')
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?Sum(Sum(7))
if v := o {
println('some ' + ss(v))
}
}

fn second() {
mut o := ?Sum(Sum(7))
f := fn [mut o] () {
o = Sum('z')
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?Sum(Sum(7))
if v := o {
println('some ' + ss(v))
}
}
f()
}

fn main() {
first()
println('----')
second()
}
