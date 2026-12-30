import units

type MyDegree = f64

fn main() {
	l := units.sorted([MyDegree(2), MyDegree(3), MyDegree(1)])
	println('${f64(l[0])} ${f64(l[1])} ${f64(l[2])}')
}
