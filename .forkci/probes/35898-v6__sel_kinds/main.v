import other
import value { Ali, Box, BoxInt, Fix, Kind, Nums, Opts, Real, RealAli, Table, Value }

fn main() {
	other.touch()
	mut a := Nums{}
a << 1
mut b := Table{}
b['x'] = 1
d := Fix{}
f := Ali{}
println('${a.len}${b.len}${d[1]}${f.n}')
}
