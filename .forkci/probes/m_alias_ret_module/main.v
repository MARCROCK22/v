import units

type Id = int

fn name[T](_ T) string {
	return T.name
}

fn main() {
	b := units.Box[Id]{1}
	c := units.Box[units.Id]{'x'}
	println(name(b.get()) + ' ' + units.name(b.get()))
	println(name(c.get()) + ' ' + units.name(c.get()))
	println(name(b.meters()) + ' ' + units.name(b.meters()))
	println(name(b.own_id()) + ' ' + units.name(b.own_id()))
	println(b.name_of_get())
	println(c.name_of_get())
}
