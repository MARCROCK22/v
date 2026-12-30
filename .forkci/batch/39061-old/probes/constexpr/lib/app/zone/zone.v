module zone

import lib.zone

pub const limit = 77
const shifted = 1 << zone.limit
const list = [zone.limit, limit]
const text = 'l${zone.limit}'

@[params]
pub struct Opt {
	n int = zone.limit
	m int = limit
}

fn opt(o Opt) string {
	return '${o.n}/${o.m}'
}

pub fn report() string {
	mut n := 0
	for _ in 0 .. zone.limit {
		n++
	}
	kind := match n {
		zone.limit { 'low' }
		limit { 'own' }
		else { 'none' }
	}
	return '${shifted} ${list} ${text} ${opt()} ${n} ${kind} ${n in [zone.limit]} ${n in [limit]} ${-zone.limit} ${f64(zone.limit) / 2}'
}
