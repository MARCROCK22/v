import other
import mid
import value

type Value = bool | string

fn name(r Value) string {
	return match r {
		bool { 'bool' }
		string { 'string' }
	}
}

fn main() {
	other.touch()
	g := mid.G[Value]{}
	println('${name(g.t)} ${name(g.l[0])} ${value.name(g.r)} ${g.l[0] is bool} ${g.r is string}')
}
