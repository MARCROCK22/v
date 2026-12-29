import other
import value { Ali, Box, BoxInt, Fix, Kind, Nums, Opts, Real, RealAli, Table, Value }

fn main() {
	other.touch()
	a := Box[int]{}
b := Box[Value]{}
d := Box[Real]{ v: Real{} }
e := Box[Box[Value]]{}
f := Box[[]Value]{}
g := Box[Kind]{}
h := Box[Nums]{}
println('${a.k}${b.k}${b.v.n}${value.name(d.v)}${e.v.k}${e.v.v.n}${f.v.len}${int(g.v)}${h.v.len}')
}
