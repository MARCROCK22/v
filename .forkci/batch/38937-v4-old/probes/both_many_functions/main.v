import m

struct Circle {
	z string = 'mine'
}

fn (c Circle) area() int {
	return -1
}

enum Kind {
	b
	a
}

type Shape = string | Circle

type Num = string

interface HasArea {
	z string
}

const size = 'main'
const items = ['main']

fn twice(n int) int {
	return -n
}

fn find(n int) ?int {
	return -n
}

fn show(s Shape) string {
	return 'main'
}

fn same[T](x T) string {
	return 'main'
}

struct Own {
	box m.Box
	cb m.Cb
}

fn f0() string {
	size := "loc0"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f1() string {
	size := "loc1"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f2() string {
	size := "loc2"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f3() string {
	size := "loc3"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f4() string {
	size := "loc4"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f5() string {
	size := "loc5"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f6() string {
	size := "loc6"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f7() string {
	size := "loc7"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f8() string {
	size := "loc8"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f9() string {
	size := "loc9"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f10() string {
	size := "loc10"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f11() string {
	size := "loc11"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f12() string {
	size := "loc12"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f13() string {
	size := "loc13"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f14() string {
	size := "loc14"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f15() string {
	size := "loc15"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f16() string {
	size := "loc16"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f17() string {
	size := "loc17"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f18() string {
	size := "loc18"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f19() string {
	size := "loc19"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f20() string {
	size := "loc20"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f21() string {
	size := "loc21"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f22() string {
	size := "loc22"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f23() string {
	size := "loc23"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f24() string {
	size := "loc24"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f25() string {
	size := "loc25"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f26() string {
	size := "loc26"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f27() string {
	size := "loc27"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f28() string {
	size := "loc28"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f29() string {
	size := "loc29"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f30() string {
	size := "loc30"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f31() string {
	size := "loc31"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f32() string {
	size := "loc32"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f33() string {
	size := "loc33"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f34() string {
	size := "loc34"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f35() string {
	size := "loc35"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f36() string {
	size := "loc36"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f37() string {
	size := "loc37"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f38() string {
	size := "loc38"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f39() string {
	size := "loc39"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f40() string {
	size := "loc40"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f41() string {
	size := "loc41"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f42() string {
	size := "loc42"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f43() string {
	size := "loc43"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f44() string {
	size := "loc44"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f45() string {
	size := "loc45"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f46() string {
	size := "loc46"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f47() string {
	size := "loc47"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f48() string {
	size := "loc48"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f49() string {
	size := "loc49"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f50() string {
	size := "loc50"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f51() string {
	size := "loc51"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f52() string {
	size := "loc52"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f53() string {
	size := "loc53"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f54() string {
	size := "loc54"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f55() string {
	size := "loc55"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f56() string {
	size := "loc56"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f57() string {
	size := "loc57"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f58() string {
	size := "loc58"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f59() string {
	size := "loc59"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f60() string {
	size := "loc60"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f61() string {
	size := "loc61"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f62() string {
	size := "loc62"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f63() string {
	size := "loc63"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f64() string {
	size := "loc64"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f65() string {
	size := "loc65"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f66() string {
	size := "loc66"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f67() string {
	size := "loc67"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f68() string {
	size := "loc68"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f69() string {
	size := "loc69"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f70() string {
	size := "loc70"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f71() string {
	size := "loc71"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f72() string {
	size := "loc72"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f73() string {
	size := "loc73"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f74() string {
	size := "loc74"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f75() string {
	size := "loc75"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f76() string {
	size := "loc76"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f77() string {
	size := "loc77"
	o := Own{}
	b := map[string]m.Box{}['q']
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f78() string {
	size := "loc78"
	o := Own{}
	b := m.Box{}
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn f79() string {
	size := "loc79"
	o := Own{}
	b := o.box
	return "${b.a} ${b.b} ${b.c} ${b.d} ${o.cb.cb()} ${o.cb.a} ${size.len > 3}"
}

fn main() {
	mut all := map[string]int{}
	all[f0()]++
	all[f1()]++
	all[f2()]++
	all[f3()]++
	all[f4()]++
	all[f5()]++
	all[f6()]++
	all[f7()]++
	all[f8()]++
	all[f9()]++
	all[f10()]++
	all[f11()]++
	all[f12()]++
	all[f13()]++
	all[f14()]++
	all[f15()]++
	all[f16()]++
	all[f17()]++
	all[f18()]++
	all[f19()]++
	all[f20()]++
	all[f21()]++
	all[f22()]++
	all[f23()]++
	all[f24()]++
	all[f25()]++
	all[f26()]++
	all[f27()]++
	all[f28()]++
	all[f29()]++
	all[f30()]++
	all[f31()]++
	all[f32()]++
	all[f33()]++
	all[f34()]++
	all[f35()]++
	all[f36()]++
	all[f37()]++
	all[f38()]++
	all[f39()]++
	all[f40()]++
	all[f41()]++
	all[f42()]++
	all[f43()]++
	all[f44()]++
	all[f45()]++
	all[f46()]++
	all[f47()]++
	all[f48()]++
	all[f49()]++
	all[f50()]++
	all[f51()]++
	all[f52()]++
	all[f53()]++
	all[f54()]++
	all[f55()]++
	all[f56()]++
	all[f57()]++
	all[f58()]++
	all[f59()]++
	all[f60()]++
	all[f61()]++
	all[f62()]++
	all[f63()]++
	all[f64()]++
	all[f65()]++
	all[f66()]++
	all[f67()]++
	all[f68()]++
	all[f69()]++
	all[f70()]++
	all[f71()]++
	all[f72()]++
	all[f73()]++
	all[f74()]++
	all[f75()]++
	all[f76()]++
	all[f77()]++
	all[f78()]++
	all[f79()]++
	println(all)
	println(Circle{}.z)
	println(int(Kind.b))
	println(size)
	println(items)
	println(twice(1))
	println(show(Circle{}))
	println(same(1))
}
