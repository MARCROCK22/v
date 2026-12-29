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
	f ?f64
}

fn plain(x ?f64) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?f64) string {
	return plain(x)
}

fn val(v f64) string {
	return '${v}'
}

fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}

fn gany[T](_ T) string {
	return T.name
}

fn many(xs ...?f64) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn change(mut x ?f64) {
	x = 2.5
}

fn back(x ?f64) ?f64 {
	return x
}
fn first() {
mut o := ?f64(1.5)
o = 2.5
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?f64(1.5)
if v := o {
println('some ' + '${v}')
}
}

fn second() {
mut o := ?f64(1.5)
f := fn [mut o] () {
o = 2.5
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?f64(1.5)
if v := o {
println('some ' + '${v}')
}
}
f()
}

fn main() {
first()
println('----')
second()
}
