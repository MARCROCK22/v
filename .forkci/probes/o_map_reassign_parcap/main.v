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

fn back(x ?map[string]int) ?map[string]int {
	return x
}

fn change(mut x ?map[string]int) {
	x = {
'b': 2
}
}
fn par(mut o ?map[string]int) {
f := fn [mut o] () {
o = {
'b': 2
}
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?map[string]int({
'a': 1
})
if v := o {
println('some ' + '${v}')
}
}
f()
}
fn first() {
mut o := ?map[string]int({
'a': 1
})
o = {
'b': 2
}
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?map[string]int({
'a': 1
})
if v := o {
println('some ' + '${v}')
}
}

fn second() {
mut o := ?map[string]int({
'a': 1
})
par(mut o)
}

fn main() {
first()
println('----')
second()
}
