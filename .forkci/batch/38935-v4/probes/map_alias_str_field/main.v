type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Box {
	by_name map[string]Id
}

fn main() {
	b := Box{
		by_name: {
			'k': Id(2)
		}
	}
	println(b.by_name)
}
