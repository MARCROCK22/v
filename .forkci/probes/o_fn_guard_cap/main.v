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
	f ?Fun
}

fn plain(x ?Fun) string {
	return if v := x { 'some ' + '${v()}' } else { 'none' }
}

fn (b Box) plain(x ?Fun) string {
	return plain(x)
}

fn val(v Fun) string {
	return '${v()}'
}

fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}

fn gany[T](_ T) string {
	return T.name
}

fn many(xs ...?Fun) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn change(mut x ?Fun) {
	x = Fun(eight)
}

fn back(x ?Fun) ?Fun {
	return x
}
fn first() {
mut o := ?Fun(Fun(seven))
if v := o {
println('some ' + '${v()}')
} else {
println('none')
}
}

fn second() {
mut o := ?Fun(Fun(seven))
f := fn [mut o] () {
if v := o {
println('some ' + '${v()}')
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
