struct Item {
mut:
	n    int
	tags []string
}

fn (mut i Item) bump() {
	i.n++
}

fn (i Item) twice() int {
	return i.n * 2
}

fn change(mut i Item) {
	i.n += 10
}

fn read(i Item) int {
	return i.n
}

fn read_ref(i &Item) int {
	return i.n
}

fn main() {
	mut items := [Item{ n: 1 }, Item{ n: 2 }]
	for mut i in items {
		i.bump()
		change(mut i)
		i.tags << 't'
		println(i.twice() + read(i) + read_ref(i))
		if i.n == 12 {
			i.n = 0
		}
		c := i
		i.n += 1
		println(c.n + i.n)
		println('${i.n} ${i.tags}')
	}
	items[0] = Item{ n: 9 }
	println(items[0].n)
	mut flags := [true, false]
	for mut f in flags {
		if f {
			f = false
		} else {
			f = !f
		}
	}
	println(flags)
}
