struct Point {
mut:
	x int
	y i64
}

struct Buffer {
	tag u8
mut:
	bytes  [5]u8
	words  [3]int
	points [2]Point
	after  u16
}

struct Outer {
	first u8
mut:
	inner Buffer
	more  [4]i16
	last  bool
}

struct Named {
mut:
	names  [2]string
	nested [2]Buffer
}

struct Big {
mut:
	data [9000]u64
	n    int
}

fn change(mut a [3]int) {
	a[1] = 77
	a[2]++
}

fn replace(mut a [3]int) {
	a = [100, 200, 300]!
}

fn total(a [3]int) int {
	mut n := 0
	for v in a {
		n += v
	}
	return n
}

fn (mut b Buffer) add(i int, v int) {
	b.words[i] += v
	b.points[i].x = v
}

fn (b &Buffer) word(i int) int {
	return b.words[i]
}

fn make() Buffer {
	return Buffer{
		tag:   9
		bytes: [u8(1), 2, 3, 4, 5]!
		words: [10, -20, 30]!
		after: 65535
	}
}

fn first(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn zero() int {
	return 0
}

fn main() {
	println(sizeof(Buffer))
	println(sizeof(Outer))
	println(sizeof(Big))

	mut b := make()
	println(b)
	println(u64(voidptr(&b.words)) - u64(voidptr(&b)))
	println(u64(voidptr(&b.after)) - u64(voidptr(&b)))
	b.words[1] = 5
	b.words[2] += 7
	b.bytes[4] = 255
	b.bytes[4]++
	b.points[1].y = -4
	b.points[0] = Point{3, 4}
	println('${b.words} ${b.bytes} ${b.points[1].y} ${b.after}')

	saved := b
	b.words[0] = 1000
	println('${saved.words[0]} ${b.words[0]} ${saved == b} ${saved == saved}')

	words := b.words
	b.words[0] = 1
	println('${words[0]} ${b.words[0]} ${words == b.words} ${b.words == [1, 5, 37]!}')
	b.words = words
	println(b.words)

	change(mut b.words)
	println(b.words)
	replace(mut b.words)
	println('${b.words} ${total(b.words)} ${b.words.len}')

	p := &b.words[1]
	b.words[1] = 42
	println(*p)
	b.words[0] = 11
	println(b.words)

	b.add(1, 9)
	println('${b.word(1)} ${b.points[1].x} ${(&b).word(0)}')

	for i, v in b.words {
		println('${i} ${v}')
	}
	for mut v in b.words {
		v *= 2
	}
	println(b.words)
	for point in b.points {
		print('${point.x} ')
	}
	println('')
	println(b.words[1..])
	println(b.bytes[..2].len)
	mut dynamic := b.words[..].clone()
	dynamic << 4
	println('${dynamic} ${b.words}')
	println(5 in b.bytes)

	mut o := Outer{
		inner: make()
		more:  [i16(-1), 2, -3, 4]!
		last:  true
	}
	o.inner.words[2] = 8
	o.more[0]--
	println('${o.inner.words} ${o.more} ${o.last} ${o.inner.words[zero()]}')
	o.inner = b
	b.words[0] = 0
	println('${o.inner.words} ${o.more} ${o.last}')

	mut list := [make(), b]
	list[0].words[0] = 6
	list[1].points[0].x = 66
	println('${list[0].words} ${list[1].points[0].x} ${b.points[0].x}')
	taken := list[0]
	list[0].words[0] = 7
	println('${taken.words[0]} ${list[0].words[0]}')

	mut big := &Big{}
	big.data[8999] = 12
	big.n = 3
	other := *big
	big.data[8999]++
	println('${other.data[8999]} ${big.data[8999]} ${other.n} ${big.data.len}')

	mut c := Buffer{}
	unsafe { vmemcpy(&c, &b, int(sizeof(Buffer))) }
	println('${c.words} ${c.after} ${c == b}')
	unsafe { vmemcpy(&c.words[0], &saved.words[0], int(sizeof(c.words))) }
	println(c.words)
	println(make().words[1])
	println(make().words)
	changed := Buffer{
		...b
		words: [1, 2, 3]!
	}
	println('${changed.words} ${changed.bytes} ${b.words}')
	index := 3
	if word := b.words[index] {
		println(word)
	} else {
		println('none')
	}
	value := b.words[index] or { -1 }
	println(value)
	b.words[1], b.words[2] = b.words[2], b.words[1]
	println(b.words)
	mut named := Named{
		names: ['a', 'bc']!
	}
	named.names[0] = 'new'
	named.nested[1].words[2] = 4
	named.nested[0] = b
	println(named)
	for name in named.names {
		println(name)
	}
	println(first(&b.words))
	println(first(&words))
	unsafe { vmemcpy(&b.words, &words, int(sizeof(words))) }
	println(b.words)
	r := &b
	println(first(&r.words))
}
