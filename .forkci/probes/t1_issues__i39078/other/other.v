module other

pub type Id = int

pub fn (i Id) str() string {
	return 'other(${int(i)})'
}

pub struct Box {
pub:
	by_name map[string]Id
}

pub fn box() Box {
	return Box{
		by_name: {
			'k': Id(2)
		}
	}
}
