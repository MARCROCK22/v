import other
import value { Ali, Box, BoxInt, Fix, Kind, Nums, Opts, Real, RealAli, Table, Value }

fn main() {
	other.touch()
	println('${value.opts()} ${value.opts(Opts{})} ${value.opts(x: 1)} ${Opts{}.v.n}')
}
