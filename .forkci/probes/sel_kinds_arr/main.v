import other
import value { Ali, Box, BoxInt, Fix, Kind, Nums, Opts, Real, RealAli, Table, Value }

fn main() {
	other.touch()
	a := []Nums{len: 2} b := []Table{len: 2} d := []Fix{len: 2} e := []Kind{len: 2} f := []Ali{len: 2} g := []Box[int]{len: 2} println('${a[1].len}${b[1].len}${d[1][1]}${int(e[1])}${f[1].n}${g[1].k}')
}
