type PId = int

fn (i &PId) str() string {
	return 'PId(${int(*i)})'
}

type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Ids = []Id
type MyMap = map[string]Id
type MyPair = [2]Id

type Sum = int | Ids | [2]Id

fn pids() []PId {
	return [PId(1), PId(2)]
}

fn pmap() map[string]PId {
	return {
		'k': PId(3)
	}
}

fn ppair() [2]PId {
	return [PId(4), PId(5)]!
}

fn get_map() MyMap {
	return MyMap({
		'k': Id(6)
	})
}

fn get_pair() MyPair {
	return MyPair([Id(7), Id(8)]!)
}

fn main() {
	println('${pids()} | ${pids().str()}')
	println('${pmap()} | ${pmap().str()}')
	println('${ppair()} | ${ppair().str()}')
	println('${get_map()} | ${get_map().str()}')
	println('${get_pair()} | ${get_pair().str()}')
	ok := true
	println('${if ok { Ids([Id(9)]) } else { Ids([]) }}')
	s1 := Sum(Ids([Id(10)]))
	s2 := Sum([Id(11), Id(12)]!)
	println('${s1}')
	println('${s2}')
}
