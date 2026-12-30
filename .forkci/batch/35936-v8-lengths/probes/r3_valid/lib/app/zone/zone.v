module zone

import lib.zone
import os
import strings

pub const limit = 7

pub enum Level {
	low  = 3
	high = 9
}

pub struct Shared {
pub mut:
	n    f64 = 1.5
	tags []string
}

pub struct Wrap {
	zone.Shared
pub mut:
	own  Shared
	seen map[string]zone.Shared
	next &Wrap = unsafe { nil }
	call fn (zone.Shared) int = plain
}

pub interface Counter {
	count() int
}

pub type Num = int | string | zone.Level

fn plain(s zone.Shared) int {
	return s.n
}

pub fn (w Wrap) count() int {
	return w.Shared.n + int(w.own.n * 2) + w.seen.len
}

fn (mut w Wrap) grow(by int) {
	w.n += by
	w.own.tags << by.str()
	w.seen['k${by}'] = zone.Shared{by}
}

fn pick(level zone.Level) string {
	return match level {
		.low { 'low' }
		.high { 'high' }
	}
}

fn num(n Num) string {
	match n {
		int { return 'i${n + 1}' }
		string { return 's${n.len}' }
		zone.Level { return pick(n) }
	}
}

fn find(key string, w Wrap) !zone.Shared {
	return w.seen[key] or { return error('no ${key}') }
}

fn first[T](list []T) ?T {
	if list.len > 0 {
		return list[0]
	}
	return none
}

pub fn report() string {
	mut out := strings.new_builder(20)
	defer {
		unsafe { out.free() }
	}
	mut w := Wrap{}
	w.grow(1)
	w.grow(2)
	c := Counter(w)
	out.write_string('${c.count()} ${w.call(w.Shared)} ${w.own.tags}')
	found := find('k2', w) or { zone.Shared{} }
	missing := find('k9', w) or {
		assert err.msg() == 'no k9'
		zone.Shared.make()
	}
	out.write_string(' ${found.n} ${missing.n}')
	values := [Num(4), Num('abc'), Num(zone.Level.high)].map(num(it))
	top := first([zone.Shared{3}, zone.Shared{4}]) or { zone.Shared{} }
	list := [zone.Shared{8}, zone.Shared{6}].sorted(a.n < b.n)
	level := Level.high
	out.write_string(' ${values} ${top.n} ${list[0].n} ${int(level)} ${pick(.low)} ${zone.total()} ${os.path_separator.len}')
	return out.str()
}
