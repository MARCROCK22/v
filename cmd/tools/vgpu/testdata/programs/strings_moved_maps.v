@[heap]
struct Entry {
	scope map[string]int
}

struct Saved {
	entries map[string]int
}

@[heap]
struct Cache {
mut:
	all     []&Entry
	active  map[string]int
	by_name map[string]map[string]int
	lists   []map[string]int
	tc      &Cache = unsafe { nil }
}

fn (mut c Cache) closure() map[string]int {
	for entry in c.all {
		return entry.scope
	}
	scope := {
		'a': 1
		'b': 2
	}
	c.all << &Entry{
		scope: scope.clone()
	}
	return scope
}

fn (mut c Cache) with(extra string) {
	mut old := c.active.move()
	mut mine := c.closure()
	c.active = mine.move()
	println('${extra} ${c.active} ${mine.len} ${old.len}')
	c.active = old.move()
	println('${c.active} ${old}')
}

fn (mut c Cache) nested(name string, n int) {
	mut taken := c.by_name[name].move()
	taken['taken'] = n
	c.by_name['other'] = taken.move()
	println('${c.by_name} ${taken}')
	mut part := c.lists[n - 1].move()
	part['part'] = n
	println('${c.lists} ${part}')
	c.lists[n] = part.move()
	println(c.lists)
	mut inner := c.tc.active.move()
	inner['inner'] = n
	println('${c.tc.active} ${inner} ${c.active}')
	c.tc.active = inner.move()
}

fn empty_it(mut m map[string]int) map[string]int {
	return m.move()
}

fn main() {
	mut c := &Cache{}
	c.tc = c
	c.active['start'] = 5
	for name in ['x', 'y', 'z'] {
		c.with(name)
	}
	println(c.all[0].scope)
	c.by_name['one'] = {
		'1': 1
	}
	c.lists = [{
		'l': 1
	}, {
		'm': 2
	}]
	c.nested('one', 1)
	mut m := {
		'k': 7
	}
	s := Saved{
		entries: m.move()
	}
	println('${s} ${m}')
	m['again'] = 1
	got := empty_it(mut m)
	println('${got} ${m.len}')
	m['third'] = 3
	println('${got} ${m}')
}
