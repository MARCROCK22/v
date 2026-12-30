type Id = int

fn (i Id) str() string {
	return 'number ${int(i)}'
}

type Val = string | Id

fn show(o ?Val) {
	if o != none {
		println(o)
		if o is Id {
			println(o)
			println('${o}')
			println(o.str())
		}
	}
}

fn main() {
	show(Val(Id(1)))
}
