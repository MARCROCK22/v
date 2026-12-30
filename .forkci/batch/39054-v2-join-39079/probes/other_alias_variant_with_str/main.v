type Id = int
type Name = string

fn (n Name) str() string {
	return 'name ' + string(n)
}

struct Item {
	n int
}

fn (i Item) str() string {
	return 'item ${i.n}'
}

type Value = Id | Item | Name

fn plain(v Value) string {
	return match v {
		Id { '${v}' }
		Item { '${v}' }
		Name { '${v}' }
	}
}

fn option(v ?Value) string {
	if v != none {
		return match v {
			Id { '${v}' }
			Item { '${v}' }
			Name { '${v}' }
		}
	}
	return 'none'
}

fn main() {
	for v in [Value(Id(3)), Value(Item{4}), Value(Name('x'))] {
		println(option(v) == plain(v))
	}
	println(option(Value(Item{4})))
	println(option(Value(Name('x'))))
}
