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
	println(rows()[1])
	println(by_list()['k'])
	println(by_list()['k'] or { []Id{} })
	println(ids()[..1])
	println(ids()[1])
	x := rows()
	println(x[1])
	y := x[1]
	println(y)
	z := ids()[1..]
	println(z)
	w := rows()[1]
	println(w)
	m := by_list()
	println(m['k'])
	n := [by()][0]
	println(n)
	println([by()][0])
}
