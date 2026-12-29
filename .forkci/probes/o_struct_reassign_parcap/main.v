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
	f ?Qst
}

fn plain(x ?Qst) string {
	return if v := x { 'some ' + '${v.x}' } else { 'none' }
}

fn (b Box) plain(x ?Qst) string {
	return plain(x)
}

fn val(v Qst) string {
	return '${v.x}'
}

fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}

fn gany[T](_ T) string {
	return T.name
}

fn many(xs ...?Qst) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn back(x ?Qst) ?Qst {
	return x
}

fn change(mut x ?Qst) {
	x = Qst{
x: 6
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
