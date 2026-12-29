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






}
fn par(mut o ?Qst) {
f := fn [mut o] () {
o = Qst{
x: 6
}
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?Qst(Qst{
x: 5
})
if v := o {
println('some ' + '${v.x}')
}
}
f()
}
fn first() {
mut o := ?Qst(Qst{
x: 5
})
o = Qst{
x: 6
}
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?Qst(Qst{
x: 5
})
if v := o {
println('some ' + '${v.x}')
}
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
