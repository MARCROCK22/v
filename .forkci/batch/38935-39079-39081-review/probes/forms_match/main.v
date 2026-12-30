type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Box {
	ids []Id
	by  map[string]Id
}

fn ids() []Id {
	return [Id(1), Id(2)]
}

fn rows() [][]Id {
	return [ids(), [Id(3)]]
}

fn by() map[string]Id {
	return {
		'k': Id(4)
	}
}

fn by_list() map[string][]Id {
	return {
		'k': [Id(5)]
	}
}

fn box() Box {
	return Box{ids(), by()}
}

fn main() {
	println(match ids().len {
		2 { ids() }
		else { []Id{} }
	})
	x := match ids().len {
		2 { ids() }
		else { []Id{} }
	}
	println(x)
}
