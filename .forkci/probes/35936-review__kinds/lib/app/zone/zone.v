module zone

import lib.zone

pub const limit = 77
pub const names = [1, 2, 3]

pub enum Mode {
	fast
	off
}

pub struct Shared {
pub mut:
	total f64
	items []string
}

pub fn (s Shared) show() string {
	return 'app'
}

pub interface Shower {
	show() string
	other()
}

pub type Any = Shared | string

pub struct Box[T] {
pub mut:
	item  T
	count int = 1
}

pub fn (b Box[T]) size() int {
	return b.count
}

struct State {
mut:
	number ?int
	list   []int
}

pub struct Wrap {
	zone.Shared
pub mut:
	extra Shared
}

fn none_int() ?int {
	return none
}

pub fn kinds() []string {
	mut out := []string{}
	x := none_int() or {
		mut m := zone.Mode.fast
		own := Mode.fast
		out << '${int(m)} ${int(own)} ${m} ${own}'
		m = .slow
		out << match m {
			.off { 'o' }
			.slow { 's' }
			.fast { 'f' }
		}
		f := zone.make
		s := zone.Shared.new(3)
		out << '${f(4).id} ${s.id} ${s.show()} ${Shared{}.show()}'
		t := spawn zone.make(8)
		out << t.wait().id.str()
		u := zone.Shared{
			...zone.make(9)
			label: 'u'
		}
		out << '${u.id} ${u.label}'
		out << zone.names[1] + ' ' + zone.table['a'].str()
		for i, n in zone.names {
			out << '${i}${n}'
		}
		any_value := zone.Any(zone.make(5))
		if any_value is zone.Shared {
			out << 'is ${any_value.id}'
		}
		out << match any_value {
			zone.Shared { 'S' }
			int { 'I' }
		}
		shower := zone.Shower(s)
		out << shower.show()
		out << zone.apply(fn (n int) int {
			return n + zone.limit + limit
		}, 1).str()
		mut table := map[string]zone.Shared{}
		table['k'] = zone.make(6)
		table['k'].id += 1
		out << table['k'].id.str()
		out << [zone.make(1), zone.make(2)].map(it.id + zone.limit).str()
		out << [zone.make(2), zone.make(1)].sorted(a.id < b.id).map(it.id).str()
		7
	}
	out << x.str()
	return out
}

pub fn boxes() []string {
	mut out := []string{}
	x := none_int() or {
		mut b := zone.Box[State]{}
		b.item.list << 3
		mut c := Box[State]{}
		c.item.list << 4
		c.item.list << 5
		d := zone.Box[zone.Shared]{
			item: zone.make(12)
		}
		mut e := Box[zone.Shared]{
			item: zone.make(13)
		}
		e.item.id++
		mut g := zone.Box[Shared]{}
		g.item.items << 'z'
		out << '${b.item.list} ${b.size()} ${c.item.list} ${c.size()}'
		out << '${d.item.id} ${d.size()} ${e.item.id} ${e.size()} ${g.item.items} ${g.size()}'
		out << zone.describe[State]()
		out << zone.describe[zone.Shared]()
		out << zone.describe[Shared]()
		mut w := Wrap{}
		w.label = 'emb'
		w.extra.items << 'e'
		out << '${w.label} ${w.id} ${w.extra.items} ${w.show()}'
		1
	}
	out << x.str()
	return out
}
