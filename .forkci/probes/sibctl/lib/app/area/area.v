module area

import lib.zone

struct State {
mut:
	number ?int
	list   []int
}

pub struct Shared {
pub mut:
	total f64
	items []string
}

enum Mode {
	fast
	off
}

interface Reader {
	read_app() int
}

struct Source {
	value int
}

fn (s Source) read_app() int {
	return s.value
}

type Num = int

type Either = Shared | State

struct Box[T] {
mut:
	item  T
	count int
}

const state = &State{}

fn helper() int {
	return 40
}

fn none_int() ?int {
	return none
}

pub fn next() int {
	mut s := unsafe { state }
	return s.number or {
		n := zone.number() + 1
		s.number = n
		n
	}
}

fn pointer_state() int {
	mut s := &State{}
	x := s.number or {
		n := zone.number() + 1
		s.number = n
		s.list << n
		s.list[0]
	}
	return x + s.list.len
}

fn value_state() int {
	mut s := State{}
	x := s.number or {
		n := zone.number() + 1
		s.number = n
		s.list << n
		s.list[0]
	}
	return x + s.list.len
}

fn array_state() int {
	mut a := []State{len: 2}
	x := a[1].number or {
		n := zone.number() + 1
		a[1].number = n
		a[1].list << n
		a[1].list[0]
	}
	return x + a[1].list.len
}

fn map_state() int {
	mut m := map[string]State{}
	m['a'] = State{}
	x := none_int() or {
		n := zone.number() + 1
		m['a'].number = n
		m['a'].list << n
		m['a'].list[0]
	}
	return x + m['a'].list.len
}

fn map_array_state() int {
	mut m := map[string][]State{}
	m['a'] = [State{}]
	x := none_int() or {
		n := zone.number() + 1
		m['a'][0].number = n
		m['a'][0].list << n
		m['a'][0].list[0]
	}
	return x + m['a'][0].list.len
}

fn fixed_state() int {
	mut f := [2]State{}
	x := none_int() or {
		n := zone.number() + 1
		f[1].number = n
		f[1].list << n
		f[1].list[0]
	}
	return x + f[1].list.len
}

fn option_state() int {
	mut o := ?State(State{})
	x := none_int() or {
		n := zone.number() + 1
		if mut v := o {
			v.number = n
			v.list << n
			v.list[0]
		} else {
			0
		}
	}
	return x
}

fn enum_mode() int {
	mut mode := Mode.off
	x := none_int() or {
		n := zone.mode()
		if mode == .off {
			mode = .fast
		}
		n
	}
	return x * 10 + int(mode)
}

fn iface() int {
	mut r := Reader(Source{ value: 5 })
	x := none_int() or {
		n := zone.number()
		r = Source{
			value: n + 6
		}
		r.read_app()
	}
	return x
}

fn alias_num() int {
	mut v := Num(1)
	x := none_int() or {
		n := zone.number()
		v = Num(n + 3)
		int(v)
	}
	return x
}

fn sum_either() int {
	mut e := Either(State{})
	x := none_int() or {
		n := zone.number()
		e = Shared{
			total: n
			items: ['a', 'b']
		}
		if mut e is Shared {
			e.items << 'c'
			e.items.len
		} else {
			0
		}
	}
	return x
}

fn box_state() int {
	mut b := Box[State]{
		count: 1
	}
	x := none_int() or {
		n := zone.number()
		b.item.list << n
		b.item.list.len + b.count
	}
	return x
}

fn private_fn() int {
	x := none_int() or {
		n := zone.number()
		n + helper()
	}
	return x
}

fn both() string {
	mut own := Shared{
		total: 1.5
	}
	mut other := zone.shared_value()
	mut made := zone.Shared{
		label: 'made'
		id:    3
	}
	mut list := []zone.Shared{}
	mut table := map[string]zone.Shared{}
	x := none_int() or {
		n := zone.number()
		own.items << 'x'
		other.label += '!'
		other.id += n
		made.id++
		list << zone.Shared{
			label: 'l'
		}
		list << made
		table['k'] = other
		table['k'].id++
		own.items.len
	}
	return '${x} ${own.total} ${other.label} ${other.id} ${made.label} ${made.id} ${list[1].id} ${table['k'].id}'
}

fn closure_state() int {
	mut s := &State{}
	add := fn [mut s] (n int) int {
		s.list << n
		return s.list.len
	}
	x := none_int() or {
		n := zone.number()
		add(n)
	}
	return x + s.list.len
}

pub fn report() []string {
	return [
		'next ${next()}',
		'pointer ${pointer_state()}',
		'value ${value_state()}',
		'array ${array_state()}',
		'map ${map_state()}',
		'maparray ${map_array_state()}',
		'fixed ${fixed_state()}',
		'option ${option_state()}',
		'enum ${enum_mode()}',
		'iface ${iface()}',
		'alias ${alias_num()}',
		'sum ${sum_either()}',
		'box ${box_state()}',
		'privfn ${private_fn()}',
		'both ${both()}',
		'closure ${closure_state()}',
	]
}
