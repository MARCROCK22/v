struct Item {
mut:
	id    int
	parts [4]int
	name  string
}

struct Store {
mut:
	items []Item
	refs  []&Item
}

fn (i Item) label() string {
	return '${i.name}:${i.id}'
}

fn (i Item) itself() Item {
	return i
}

fn (i Item) parts_copy() [4]int {
	return i.parts
}

fn (i Item) part_slice() []int {
	return i.parts[1..3].clone()
}

fn (i Item) change(mut s Store) int {
	s.items[0].id = 50
	return i.id
}

fn (i &Item) ref_id() int {
	return i.id
}

fn (i &Item) address() &Item {
	return i
}

fn (i &Item) keep(mut s Store) {
	s.refs << i
}

fn (s &Store) at(i int) &Item {
	return &s.items[i]
}

fn (s &Store) value(i int) Item {
	return s.items[i]
}

fn walk(s &Store, item &Item, n int) int {
	if n == 0 {
		return item.id
	}
	next := s.items[n % s.items.len]
	return walk(s, item, n - 1) + walk(s, &next, 0)
}

fn show(item &Item) string {
	return 'item ${item.name} ${item.label()}'
}

fn hold(item &Item, mut s Store) string {
	s.refs << item
	return 'held ${item.name}'
}

fn work(item &Item) int {
	return item.id * 2
}

fn keep_all(mut s Store) {
	a := Item{
		id:   70
		name: 'a'
	}
	a.keep(mut s)
	b := Item{
		id:   71
		name: 'b'
	}
	println(hold(&b, mut s))
	c := Item{
		id:   72
		name: 'c'
	}
	t := spawn work(&c)
	println(t.wait())
	d := Item{
		id:   73
		name: 'd'
	}
	println('${show(&d)} ${d.ref_id()}')
}

fn clobber(n int) int {
	x := [n, n + 1, n + 2, n + 3, n + 4, n + 5, n + 6, n + 7, n + 8, n + 9]!
	return if n > 0 { clobber(n - 1) + x[n % 10] } else { x[0] }
}

fn main() {
	mut s := Store{}
	for i in 0 .. 4 {
		s.items << Item{
			id:    i
			name:  'n${i}'
			parts: [i, i + 1, i + 2, i + 3]!
		}
	}
	p := s.at(0)
	println(p.label() + s.at(1).label() + s.value(2).label())
	println(s.at(0).change(mut s))
	println(p.change(mut s))
	mut q := s.at(2).itself()
	q.id = 9
	println('${q.label()} ${s.items[2].label()}')
	x := s.value(3).parts_copy()
	y := s.at(3).part_slice()
	z := s.value(3).itself().itself().label()
	println('${x} ${y} ${z}')
	println(s.value(1).ref_id() + s.value(3).address().id)
	keep_all(mut s)
	println(clobber(30))
	for r in s.refs {
		println(r.label())
	}
	println(walk(&s, s.at(1), 6))
	mut n := 0
	for i in 0 .. 200000 {
		n += s.at(i % 4).label().len + s.value(i % 4).itself().ref_id()
	}
	println(n)
}
