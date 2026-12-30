module holder

import maps.zone

pub fn get() zone.Shared {
	return zone.Shared{
		label: 'a'
		id:    2
	}
}

pub fn list() []zone.Shared {
	return [get(), zone.Shared{'b', 3}]
}

pub fn fixed() [zone.limit]zone.Shared {
	return [zone.limit]zone.Shared{init: zone.Shared{'f', index}}
}

pub fn table() map[string]zone.Shared {
	return {
		'k': get()
	}
}

pub fn maybe(ok bool) ?zone.Shared {
	return if ok { get() } else { none }
}

pub fn result(ok bool) !zone.Shared {
	return if ok { get() } else { error('no') }
}

pub fn pointer() &zone.Shared {
	return &zone.Shared{'p', 4}
}

pub fn level() zone.Level {
	return .high
}

pub fn number() zone.Number {
	return zone.Number(6)
}

pub fn either(first bool) zone.Either {
	return if first { zone.Either(get()) } else { zone.Either(7) }
}

pub fn named() zone.Named {
	return get()
}

pub fn box() zone.Box[int] {
	return zone.Box[int]{9}
}

pub fn shared_box() zone.Box[zone.Shared] {
	return zone.Box[zone.Shared]{get()}
}

pub fn maker() fn (int) zone.Shared {
	return fn (id int) zone.Shared {
		return zone.Shared{'m', id}
	}
}

pub fn pair() (zone.Shared, int) {
	return get(), 5
}

pub fn conf() zone.Conf {
	return zone.Conf{}
}
