type Num = int

fn (n Num) str() string {
	return 'num ${int(n)}'
}

fn main() {
	o := ?Num(Num(3))
	if o != none {
		println(o)
		println('${o}')
	}
	if n := o {
		println(n.str())
	}
}
