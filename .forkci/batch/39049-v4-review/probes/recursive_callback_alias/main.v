import units

type Handlers = map[string]fn (Handlers)

fn main() {
	println(units.size(Handlers{}))
}
