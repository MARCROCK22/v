import tags

interface Named {
	name() string
}

struct Tag {
	n int
}

fn (t Tag) name() string {
	return 'tag ${t.n}'
}

struct Wrap {
	tags.Outer
	k int = 6
}

fn main() {
	a := tags.Outer{
		Named: tags.Named{
			n: 8
		}
	}
	b := Wrap{
		Outer: tags.Outer{
			n: 9
		}
	}
	c := Wrap{
		n: 2
	}
	println('${a.n} ${a.m} ${b.n} ${b.m} ${b.k} ${c.n} ${c.m} ${c.k}')
}
