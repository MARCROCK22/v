type Id = int

fn (i Id) str() string {
	return 'number ${int(i)}'
}

type Val = string | Id

fn text(v Val) string {
	return match v {
		string { v }
		Id { '${v}' }
	}
}

fn main() {
	println(text(Val(Id(1))))
	v := Val(Id(1))
	if v is Id {
		println(v.str())
		x := v
		println(x)
	}
}
