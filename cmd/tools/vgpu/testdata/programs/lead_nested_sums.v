struct Call {
	name string
mut:
	pos int
}

struct Import {
	mod  string
	name string
mut:
	pos int
}

type Patch = Call | Import

struct Global {
	idx int
mut:
	pos int
}

type AnyPatch = Patch | Global

type Value = Inner | []Inner | string

type Inner = int | bool

struct Code {
mut:
	patches []AnyPatch
	last    AnyPatch = Global{
		idx: 9
	}
}

fn text(p AnyPatch) string {
	return match p {
		Patch {
			match p {
				Call { 'call ${p.name} ${p.pos}' }
				Import { 'import ${p.mod}.${p.name} ${p.pos}' }
			}
		}
		Global {
			'global ${p.idx} ${p.pos}'
		}
	}
}

fn index(p Patch) int {
	return match p {
		Call { p.pos }
		Import { -p.pos }
	}
}

fn make(n int) AnyPatch {
	if n == 0 {
		return Patch(Call{
			name: 'made'
			pos:  5
		})
	}
	p := Patch(Import{'m', 'made', 6})
	if n == 1 {
		return p
	}
	return Global{n, 7}
}

fn maybe(n int) ?AnyPatch {
	if n < 0 {
		return none
	}
	return make(n)
}

fn count(values []Value) int {
	mut n := 0
	for v in values {
		match v {
			Inner {
				if v is int {
					n += v
				}
			}
			[]Inner {
				for x in v {
					if x is bool && x {
						n += 100
					}
				}
			}
			string {
				n += v.len
			}
		}
	}
	return n
}

// The field is at different places in the structs.
fn positions(patches []AnyPatch) []int {
	mut list := []int{}
	for p in patches {
		match p {
			Patch { list << p.pos * 10 }
			Global { list << p.pos }
		}
		list << p.pos
	}
	return list
}

fn main() {
	mut code := Code{}
	code.patches << Patch(Call{
		name: 'f'
		pos:  1
	})
	code.patches << Patch(Import{
		mod:  'env'
		name: 'g'
		pos:  2
	})
	code.patches << Global{
		idx: 3
		pos: 4
	}
	for p in code.patches {
		println(text(p))
		if p is Patch {
			println(index(p))
		}
	}
	println(text(code.last))
	code.last = code.patches[1]
	println(text(code.last))
	for i in 0 .. 3 {
		println(text(make(i)))
	}
	p := maybe(1) or { make(0) }
	q := maybe(-1) or { make(0) }
	println(text(p) + ', ' + text(q))
	first := code.patches[0]
	patch := first as Patch
	call := patch as Call
	println(call.name)
	println(first is Global)
	println(first !is Patch)
	println(code.patches[0] == make(0))
	println(make(0) == make(0))
	println(make(0) == make(1))
	println(make(0))
	println('${code.patches[2]}')
	values := [Value('abc'), Value(Inner(4)), Value([Inner(true), Inner(7), Inner(true)])]
	println(count(values))
	println(values)
	mut copy := code.patches.clone()
	copy[0] = Global{8, 8}
	println(text(copy[0]) + ', ' + text(code.patches[0]))
	println(positions(code.patches))
}
