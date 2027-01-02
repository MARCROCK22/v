type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Ids = []Id

struct Box {
	ids       []Id
	by        map[string]Id
	pair      [2]Id
	alias_ids Ids
}

fn make_box() Box {
	return Box{
		ids:       [Id(1)]
		by:        {
			'k': Id(2)
		}
		pair:      [Id(3), Id(4)]!
		alias_ids: Ids([Id(5)])
	}
}

fn main() {
	b := make_box()
	println('${b}')
	println('${make_box()}')
}
