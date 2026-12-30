// The method of the alias has another result type than the method of the base type.
type Name = string

fn (n Name) to_upper() int {
	return 7
}

type Ids = []int

fn (i Ids) reverse() string {
	return 'ids ${i.len}'
}

struct Row {
	name ?Name
	ids  ?Ids
}

fn main() {
	o := ?Name(Name('ab'))
	if o != none {
		println(o.to_upper() + 1)
	}
	r := Row{Name('cd'), Ids([1, 2])}
	if r.name != none {
		println(r.name.to_upper() + 2)
	}
	if r.ids != none {
		println(r.ids.reverse() + '!')
	}
}
