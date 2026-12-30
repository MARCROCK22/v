import units

type Degree = f64

fn main() {
	l := units.sorted([Degree(2), Degree(3), Degree(1)])
	println('${f64(l[0])} ${f64(l[1])} ${f64(l[2])}')
}
