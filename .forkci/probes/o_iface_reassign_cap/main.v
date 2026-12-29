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
	f ?Ifc
}

fn plain(x ?Ifc) string {
	return if v := x { 'some ' + '${v.get()}' } else { 'none' }
}

fn (b Box) plain(x ?Ifc) string {
	return plain(x)
}





fn first() {
mut o := ?Ifc(Ifc(Qst{
x: 5
}))
o = Ifc(Qst{
x: 6
})
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?Ifc(Ifc(Qst{
x: 5
}))
if v := o {
println('some ' + '${v.get()}')
}
}

fn second() {
mut o := ?Ifc(Ifc(Qst{
x: 5
}))
f := fn [mut o] () {
o = Ifc(Qst{
x: 6
})
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?Ifc(Ifc(Qst{
x: 5
}))
if v := o {
println('some ' + '${v.get()}')
}
}
f()
}

fn main() {
first()
println('----')
second()
}
