module main

struct Q {
	x int
}

fn (q Q) get() int {
	return q.x
}

interface I {
	get() int
}

type S = int | string
type Id = int
type F = fn () int

enum E {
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

fn ss(v S) string {
	return match v {
		int { 'i${v}' }
		string { 's${v}' }
	}
}

fn keep(_ voidptr) {}

struct H {
	f ?I
}

fn plain(x ?I) string {
	return if v := x { 'some ' + '${v.get()}' } else { 'none' }
}

fn (b Box) plain(x ?I) string {
	return plain(x)
}

fn val(v I) string {
	return '${v.get()}'
}

fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}

fn gany[T](_ T) string {
	return T.name
}

fn many(xs ...?I) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn change(mut x ?I) {
	x = I(Q{
x: 6
})
}

fn back(x ?I) ?I {
	return x
}
fn first() {
mut o := ?I(I(Q{
x: 5
}))
o = I(Q{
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
o = ?I(I(Q{
x: 5
}))
if v := o {
println('some ' + '${v.get()}')
}
}

fn second() {
mut o := ?I(I(Q{
x: 5
}))
f := fn [mut o] () {
o = I(Q{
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
o = ?I(I(Q{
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
