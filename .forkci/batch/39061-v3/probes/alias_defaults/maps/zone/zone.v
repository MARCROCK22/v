module zone

pub const limit = 3

pub enum Level {
	low  = 3
	high = 5
}

pub type Number = int

pub type Either = Shared | int

pub interface Named {
	text() string
}

pub struct Shared {
pub mut:
	label string
	id    int
}

pub fn (s Shared) text() string {
	return 'zone ${s.label} ${s.id}'
}

pub fn (mut s Shared) rename(label string) {
	s.label = label
}

pub struct Box[T] {
pub mut:
	value T
}

pub fn (b Box[T]) get() T {
	return b.value
}

pub struct Conf {
pub mut:
	size  int = limit
	made  int = make()
	level Level = .high
	other Level = Level.low
	item  Shared = Shared{'d', limit}
	list  []int = [limit, make()]
	run   fn () int = make
	names map[string]int = {
		'k': limit
	}
	maybe ?Shared
	num   Number = Number(limit)
	sum   Either = Shared{'s', 1}
	row   [limit]u8
}

pub fn make() int {
	return 40 + limit
}

pub fn (c Conf) text() string {
	run := c.run
	return '${c.size} ${c.made} ${int(c.level)} ${int(c.other)} ${c.item.label}${c.item.id} ${c.list} ${run()} ${c.names} ${c.maybe == none} ${c.num} ${c.sum is Shared} ${c.row.len}'
}
