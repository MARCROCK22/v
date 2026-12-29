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
	f ?Sum
}

fn plain(x ?Sum) string {
	return if v := x { 'some ' + ss(v) } else { 'none' }
}

fn (b Box) plain(x ?Sum) string {
	return plain(x)
}

fn val(v Sum) string {
	return ss(v)
}

fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}

fn gany[T](_ T) string {
	return T.name
}

fn many(xs ...?Sum) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn change(mut x ?Sum) {
	x = Sum('z')
}

fn back(x ?Sum) ?Sum {
	return x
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
