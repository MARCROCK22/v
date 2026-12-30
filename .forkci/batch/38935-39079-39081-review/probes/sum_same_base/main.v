type Id = int

fn (i Id) str() string {
	return 'number ${int(i)}'
}

type Num = int

fn (n Num) str() string {
	return 'num ${int(n)}'
}

type Val = Id | Num | int | string
type Inner = f64 | Id
type Outer = Inner | bool
type Named = Inner

fn (n Named) str() string {
	return 'named'
}

type Whole = Named | bool

fn show(v Val) {
	println(v)
	match v {
		Id, Num { println(v) }
		int { println(v) }
		string { println(v) }
	}
	match v {
		Id { println('${v}') }
		Num { println('${v}') }
		else { println('other ${v}') }
	}
}

fn main() {
	show(Id(1))
	show(Num(2))
	show(3)
	show('s')
	println(Outer(Inner(Id(4))))
	println(Whole(Named(Inner(Id(5)))))
	println([Val(Id(6)), Val(7)])
	println({
		'k': Val(Num(8))
	})
}
