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

fn eight() int {
	return 8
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
o = Fun(eight)
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?Fun(Fun(seven))
if v := o {
println('some ' + '${v()}')
}
}

fn second() {
mut o := ?Fun(Fun(seven))
f := fn [mut o] () {
o = Fun(eight)
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?Fun(Fun(seven))
if v := o {
println('some ' + '${v()}')
}
}
f()
}

fn main() {
first()
println('----')
second()
}
