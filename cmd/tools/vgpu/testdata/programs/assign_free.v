struct S {
mut:
	m map[string]int
	a []int
}

fn drop(mut m map[string]int) {
	unsafe { m.free() }
}

fn drop_list(mut a []int) {
	unsafe { a.free() }
}

struct Node {
mut:
	kids []int
	tags map[string]int
}

fn by_ref(n &Node) {
	unsafe {
		n.kids.free()
		n.tags.free()
	}
}

fn (mut n Node) free() {
	unsafe {
		n.kids.free()
	}
	n.tags['freed'] = 1
}

fn lists(mut all [][]int) {
	for mut one in all {
		unsafe { one.free() }
	}
}

fn main() {
	mut a := [1, 2, 3]
	unsafe { a.free() }
	println('${a.len} ${a.cap} ${a}')
	a << 4
	println(a)
	mut s := S{
		m: {
			'a': 1
		}
		a: [1, 2]
	}
	unsafe { s.m.free() }
	unsafe { s.a.free() }
	println('${s.m.len} ${s.a.len} ${s.m.keys()}')
	s.m = {
		'q': 2
	}
	s.a << 5
	println(s)
	mut m := {
		'z': 1
	}
	drop(mut m)
	println(m.len)
	mut l := [7, 8]
	drop_list(mut l)
	println(l.len)
	b := [1, 2]
	unsafe { b.free() }
	println(b.len)
	n := {
		'i': 1
	}
	unsafe { n.free() }
	println('${n.len} ${'i' in n}')
	mut v := [1, 2, 3, 4]
	w := unsafe { v[..2] }
	unsafe { w.free() }
	println('${w.len} ${v}')
	mut nodes := [Node{
		kids: [1]
		tags: {
			't': 1
		}
	}, Node{
		kids: [2]
		tags: {
			't': 2
		}
	}]
	unsafe { nodes[1].kids.free() }
	unsafe { by_ref(&nodes[0]) }
	println('${nodes[0].kids.len} ${nodes[0].tags.len} ${nodes[1].kids.len} ${nodes[1].tags.len}')
	unsafe { nodes[1].free() }
	println(nodes[1].tags)
	mut rows := [[1], [2, 3]]
	unsafe { rows[0].free() }
	println('${rows[0].len} ${rows[1].len}')
	lists(mut rows)
	println('${rows.len} ${rows[1].len}')
	mut words := ['a', 'b']
	mut table := {
		'x': 1
	}
	unsafe {
		(&array(&words)).free()
		(&map(&table)).free()
	}
	println('${words.len} ${table.len}')
}
