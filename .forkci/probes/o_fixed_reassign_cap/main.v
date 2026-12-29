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
	f ?[2]int
}

fn plain(x ?[2]int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?[2]int) string {
	return plain(x)
}

fn val(v [2]int) string {
	return '${v}'
}

fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}

fn gany[T](_ T) string {
	return T.name
}

fn many(xs ...?[2]int) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn change(mut x ?[2]int) {
	x = [3, 4]!
}

fn back(x ?[2]int) ?[2]int {
	return x
}
fn first() {
mut o := ?[2]int([1, 2]!)
o = [3, 4]!
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?[2]int([1, 2]!)
if v := o {
println('some ' + '${v}')
}
}

fn second() {
mut o := ?[2]int([1, 2]!)
f := fn [mut o] () {
o = [3, 4]!
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?[2]int([1, 2]!)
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
