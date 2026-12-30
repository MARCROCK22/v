type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Val = []Id | string

fn val() Val {
	return [Id(1)]
}

fn main() {
	v := val()
	println(v)
	println(val())
	if v is []Id {
		println(v)
		println('${v}')
		println(v.str())
	}
	match v {
		[]Id { println(v) }
		string { println(v) }
	}
	println(v as []Id)
	println((v as []Id)[0])
}
