module main

struct Qst {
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

fn ss(v Sum) string {
	return match v {
		int { 'i${v}' }
		string { 's${v}' }
	}
}

fn keep(_ voidptr) {}

struct H {
	f ?Ifc
}

fn plain(x ?Ifc) string {
	return if v := x { 'some ' + '${v.get()}' } else { 'none' }
}

fn (b Box) plain(x ?Ifc) string {
	return plain(x)
}

fn val(v Ifc) string {
	return '${v.get()}'
}

fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}

fn gany[T](_ T) string {
	return T.name
}

fn many(xs ...?Ifc) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn change(mut x ?Ifc) {
	x = Ifc(Qst{
x: 6
})
}

fn back(x ?Ifc) ?Ifc {
	return x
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
