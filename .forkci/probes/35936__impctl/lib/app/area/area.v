module area

import lib.zone

pub struct Shared {
pub mut:
	total f64
	items []string
}

pub enum Mode {
	fast
	off
}

@[flag]
pub enum Bits {
	c
	b
}

pub interface Reader {
	read_app() int
}

pub type Num = int

pub type Either = Shared | f64

pub type Handler = fn (x int) int

pub struct Box[T] {
pub mut:
	item  T
	count int
}

pub const origin = 77

fn none_int() ?int {
	return none
}

fn takes(s zone.Shared, r &zone.Shared, l []zone.Shared, m map[string]zone.Shared) string {
	mut c := s
	mut q := l.clone()
	x := none_int() or {
		n := zone.number()
		c.id += n
		q << c
		q[0].id = n
		q.len
	}
	return '${x} ${c} ${r.label} ${q[0].id} ${m.len}'
}

fn literals() string {
	mut a := zone.Shared{
		label: 'a'
	}
	mut r := &zone.Shared{
		label: 'r'
	}
	mut l := [zone.Shared{ label: 'l' }]
	mut f := [2]zone.Shared{}
	mut g := [zone.Shared{ label: 'g' }]!
	mut e := []zone.Shared{len: 2, init: zone.Shared{
		label: 'i${index}'
	}}
	mut p := []&zone.Shared{}
	mut m := map[string]zone.Shared{}
	mut ml := {
		'k': zone.Shared{
			label: 'k'
		}
	}
	mut mm := map[string][]zone.Shared{}
	mut o := ?zone.Shared(none)
	mut ch := chan zone.Shared{cap: 2}
	x := none_int() or {
		n := zone.number()
		a.id = n
		r.id = n
		l[0].id = n
		f[1].id = n
		g[0].id = n
		e[1].id = n
		p << r
		p[0].id++
		m['a'] = zone.Shared{
			label: 'm'
		}
		m['a'].id = n
		ml['k'].id = n
		mm['z'] = []zone.Shared{len: 1}
		mm['z'][0].id = n
		o = zone.Shared{
			label: 'o'
		}
		ch <- a
		r.next or { 4 }
	}
	got := <-ch
	size := sizeof(zone.Shared)
	return '${x} ${a} ${r} ${l[0]} ${f[1].id} ${g[0]} ${e[0]} ${e[1].id} ${p[0].id} ${m['a']} ${ml['k']} ${mm['z'][0].id} ${o?} ${got} ${size > 0}'
}

fn enums() string {
	mut mode := zone.Mode.off
	mut bits := zone.Bits.a | .b
	x := none_int() or {
		n := zone.number()
		mode = .fast
		mode = unsafe { zone.Mode(n) }
		bits.set(.c)
		int(bits)
	}
	word := match mode {
		.off { 'off' }
		.slow { 'slow' }
		.fast { 'fast' }
	}
	return '${x} ${mode} ${word} ${bits.has(.a)}'
}

fn aliases() string {
	mut num := zone.Num('n')
	mut either := zone.Either(5)
	mut h := zone.Handler(fn (s zone.Shared) string {
		return s.label
	})
	mut reader := zone.Reader(zone.Shared{
		label: 'rd'
	})
	x := none_int() or {
		n := zone.number()
		num = zone.Num('n${n}')
		either = zone.Shared{
			label: 'ei'
		}
		reader = zone.Shared{
			label: 'rd2'
		}
		n
	}
	mut out := '${x} ${num.len}'
	if mut either is zone.Shared {
		either.id = zone.number()
		out += ' ${either}'
	}
	out += match either {
		zone.Shared { ' shared' }
		int { ' int' }
	}
	if mut reader is zone.Shared {
		out += ' ' + reader.label
	}
	s := either as zone.Shared
	h2 := fn [s] (t zone.Shared) string {
		mut u := t
		u.id += zone.number()
		return '${s.label}${u.id}'
	}
	return out + ' ' + h(zone.origin) + ' ' + h2(zone.origin) + ' ' + reader.read_zone()
}

fn generics() string {
	mut b := zone.Box[zone.Shared]{
		label: 'b'
	}
	mut c := zone.Box[int]{
		item: 3
	}
	mut z := []zone.Box[zone.Shared]{len: 1}
	x := none_int() or {
		n := zone.number()
		b.item.id = n
		c.item += n
		z[0].item.id = n
		n
	}
	return '${x} ${b.label} ${b.item.id} ${c.item} ${z[0].item.id} ${typeof(b.item).name}'
}

fn generic_of[T](v T) string {
	mut w := v
	mut l := []T{}
	mut s := zone.Shared{
		label: 'gen'
	}
	x := none_int() or {
		n := zone.number()
		s.id = n
		l << w
		l.len
	}
	return '${x} ${w} ${s} ${zone.origin}'
}

pub fn report() []string {
	s := zone.Shared{
		label: 's'
	}
	return [
		'takes ' + takes(s, &s, [s], {
			's': s
		}),
		'literals ' + literals(),
		'enums ' + enums(),
		'aliases ' + aliases(),
		'generics ' + generics(),
		'generic_of ' + generic_of(s) + ' ' + generic_of(3),
	]
}
