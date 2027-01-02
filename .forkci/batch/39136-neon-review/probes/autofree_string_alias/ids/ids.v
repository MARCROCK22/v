module ids

pub type Id = string

pub fn (i Id) str() string {
	return 'ids(' + string(i) + ')'
}

pub struct Item {
pub:
	id Id
}

fn make_id(s string) Id {
	return Id(s + '!')
}

fn show_param(x Id) {
	println(x)
	println('${x}')
}

pub fn run() {
	a := Id('hi')
	b := make_id('yo')
	println(a)
	println(b)
	show_param(b)
	it := Item{
		id: Id('box')
	}
	println(it)
}
