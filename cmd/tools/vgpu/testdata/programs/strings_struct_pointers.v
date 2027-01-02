struct Item {
mut:
	a int
	b string
	c [3]int
}

struct Cursor {
mut:
	p     &Item = unsafe { nil }
	slots [4]voidptr
}

fn show(n &Item) {
	println('${n.a} ${n.b} ${n.c}')
}

fn steps(data voidptr) {
	i := u32(6)
	first := unsafe { &Item(data) }
	show(unsafe { first + (i & 1) + 2 })
	show(unsafe { &first[1] })
	second := unsafe { first[1] }
	show(second)
	unsafe {
		println(first[2].b)
		println(&first[2] - first)
	}
	mut p := unsafe { first + 2 }
	p = unsafe { p - 1 }
	show(p)
	unsafe {
		p++
	}
	show(p)
	unsafe {
		p -= 2
	}
	show(p)
	copied := unsafe { *(p + 1) }
	show(copied)
}

fn writes(data voidptr, mut w Cursor) {
	mut p := unsafe { &Item(data) }
	unsafe {
		p[1].a = 7
		p[2] = Item{9, 'q', [1, 1, 1]!}
		entry := p + 3
		*entry = Item{
			a: 10
			b: 'r'
		}
		show(entry)
		w.p[0].b = 'new'
		show(&w.p[1])
		show(w.p + 2)
	}
	for k in 0 .. 2 {
		unsafe {
			p[k] = if k > 0 {
				Item{k, 's', [2, 2, 2]!}
			} else {
				Item{8, 't', [3, 3, 3]!}
			}
		}
	}
}

fn pointed_arrays() {
	nums := [4, 5, 6]
	list := unsafe { &[]int(&nums) }
	second := unsafe { &(*list)[1] }
	println(*second)
	mut items := [Item{4, 'i', [1, 1, 1]!}, Item{5, 'j', [1, 1, 1]!}]
	mut all := unsafe { &[]Item(&items) }
	show(unsafe { &(*all)[1] })
	unsafe {
		(*all)[0] = Item{6, 'k', [1, 1, 1]!}
	}
	show(items[0])
}

fn main() {
	mut a := [Item{1, 'x', [1, 2, 3]!}, Item{2, 'y', [4, 5, 6]!}, Item{3, 'z', [7, 8, 9]!}, Item{}]
	mut w := Cursor{
		p: unsafe { &a[0] }
	}
	steps(a.data)
	writes(a.data, mut w)
	for n in a {
		show(n)
	}
	pointed_arrays()
}
