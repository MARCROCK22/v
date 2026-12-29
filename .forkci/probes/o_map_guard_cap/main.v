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
	f ?map[string]int
}

fn plain(x ?map[string]int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?map[string]int) string {
	return plain(x)
}

fn val(v map[string]int) string {
	return '${v}'
}

fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}

fn gany[T](_ T) string {
	return T.name
}

fn many(xs ...?map[string]int) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn change(mut x ?map[string]int) {
	x = {
'b': 2
}
}

fn back(x ?map[string]int) ?map[string]int {
	return x
}
fn first() {
mut o := ?map[string]int({
'a': 1
})
if v := o {
println('some ' + '${v}')
} else {
println('none')
}
}

fn second() {
mut o := ?map[string]int({
'a': 1
})
f := fn [mut o] () {
if v := o {
println('some ' + '${v}')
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
