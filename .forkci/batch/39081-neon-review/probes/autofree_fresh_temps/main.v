type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type RawTag = string

fn (t RawTag) str() string {
	return string(t)
}

type Ids = []int

fn (i Ids) str() string {
	return 'Ids(${i.len}:${i[0]})'
}

interface Shown {
	str() string
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn same[T](x T) T {
	return x
}

fn read_tag(t Tag) int {
	return string(t).len
}

fn text(s Shown) string {
	return s.str()
}

fn main() {
	mut total := 0
	for i in 0 .. 10 {
		if i == 0 || i == 9 {
			println(same(Tag('a${i}_'.repeat(4))))
			println(same(RawTag('b${i}_'.repeat(4))))
			println(same(Ids([i, i + 1, i + 2])))
			println(Holder[Tag]{Tag('c${i}_'.repeat(4))}.get())
			println(text(same(Tag('e${i}_'.repeat(4)))))
		}
		total += read_tag(same(Tag('d${i}_'.repeat(4))))
	}
	println(total)
}
