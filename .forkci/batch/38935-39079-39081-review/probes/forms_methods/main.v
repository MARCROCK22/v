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
	println(ids().map(it))
	println([Id(6)].map(it))
	println(rows().first())
	println(rows().last())
	println(ids().first())
	println(ids().sorted(a > b))
	w := ids().map(it)
	println(w)
	mut x := rows()
	println(x.pop())
	println(x)
	println(by().values())
	println(by().keys())
}
