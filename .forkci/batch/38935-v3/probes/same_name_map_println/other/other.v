module other

pub type Id = int

pub fn (i Id) str() string {
	return 'other(${int(i)})'
}

pub struct Item {
pub:
	n int
}

pub struct Box {
pub:
	by_name map[string]Id
	items   map[string]Item
	lists   map[string][]Id
	keyed   map[Id]string
	pair    [2]Id
	list    []Id
	opt     ?map[string]Id
}

pub fn box() Box {
	return Box{
		by_name: {
			'k': Id(2)
		}
		items:   {
			'k': Item{3}
		}
		lists:   {
			'k': [Id(4)]
		}
		keyed:   {
			Id(5): 'v'
		}
		pair:    [Id(6), Id(7)]!
		list:    [Id(8)]
		opt:     {
			'k': Id(9)
		}
	}
}
