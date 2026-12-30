import shapes

struct Circle {
	z string = 'mine'
}

type Shape = string | Circle

const size = 90

fn twice(n int) string {
	return 'mine'
}

fn use() string {
	s := Shape(Circle{})
	return '${twice(size)} ${s is Circle} ${Shape{} is string}'
}

fn f0() string {
	size := 'loc0'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f1() string {
	size := 'loc1'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f2() string {
	size := 'loc2'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f3() string {
	size := 'loc3'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f4() string {
	size := 'loc4'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f5() string {
	size := 'loc5'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f6() string {
	size := 'loc6'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f7() string {
	size := 'loc7'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f8() string {
	size := 'loc8'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f9() string {
	size := 'loc9'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f10() string {
	size := 'loc10'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f11() string {
	size := 'loc11'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f12() string {
	size := 'loc12'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f13() string {
	size := 'loc13'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f14() string {
	size := 'loc14'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f15() string {
	size := 'loc15'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f16() string {
	size := 'loc16'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f17() string {
	size := 'loc17'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f18() string {
	size := 'loc18'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f19() string {
	size := 'loc19'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f20() string {
	size := 'loc20'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f21() string {
	size := 'loc21'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f22() string {
	size := 'loc22'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f23() string {
	size := 'loc23'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f24() string {
	size := 'loc24'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f25() string {
	size := 'loc25'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f26() string {
	size := 'loc26'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f27() string {
	size := 'loc27'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f28() string {
	size := 'loc28'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f29() string {
	size := 'loc29'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f30() string {
	size := 'loc30'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f31() string {
	size := 'loc31'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f32() string {
	size := 'loc32'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f33() string {
	size := 'loc33'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f34() string {
	size := 'loc34'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f35() string {
	size := 'loc35'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f36() string {
	size := 'loc36'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f37() string {
	size := 'loc37'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f38() string {
	size := 'loc38'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f39() string {
	size := 'loc39'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f40() string {
	size := 'loc40'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f41() string {
	size := 'loc41'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f42() string {
	size := 'loc42'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f43() string {
	size := 'loc43'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f44() string {
	size := 'loc44'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f45() string {
	size := 'loc45'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f46() string {
	size := 'loc46'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f47() string {
	size := 'loc47'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f48() string {
	size := 'loc48'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f49() string {
	size := 'loc49'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f50() string {
	size := 'loc50'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f51() string {
	size := 'loc51'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f52() string {
	size := 'loc52'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f53() string {
	size := 'loc53'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f54() string {
	size := 'loc54'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f55() string {
	size := 'loc55'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f56() string {
	size := 'loc56'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f57() string {
	size := 'loc57'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f58() string {
	size := 'loc58'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
}

fn f59() string {
	size := 'loc59'
	i := shapes.Item{
		n: size.len
	}
	s := i.shape
	o := i.other
	if s is shapes.Circle {
		if o is shapes.Circle {
			return '${s.v} ${o.v} ${i.width}'
		}
	}
	return 'bad'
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
	println(all)
	println(use())
}
