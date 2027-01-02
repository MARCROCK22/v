module other

pub type Id = int

pub fn (i Id) str() string {
	return 'other(${int(i)})'
}

pub type Key = Id

pub fn list() []Id {
	return [Id(1)]
}

pub fn by_name() map[string]Id {
	return {
		'k': Id(2)
	}
}

pub fn pair() [2]Id {
	return [Id(3), Id(4)]!
}

pub fn keys() []Key {
	return [Key(Id(5))]
}

pub fn texts() []string {
	l := list()
	m := by_name()
	p := pair()
	k := keys()
	return ['${list()}', '${l}', list().str(), l.str(), '${by_name()}', '${m}', by_name().str(), m.str(), '${pair()}', '${p}', '${keys()}', '${k}']
}
