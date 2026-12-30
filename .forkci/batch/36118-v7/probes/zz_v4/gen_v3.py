# gen_v3.py <out dir>: the cells of ../zz_matrix/gen.py plus the ones of version 3 (y_v3_*, x_z_std_v3_*).
import os
HERE = os.path.dirname(os.path.abspath(__file__))
exec(compile(open(HERE + '/../zz_matrix/gen.py').read(), 'gen.py', 'exec'))
first = len(cells)
def ask(cond): return "pub fn run[T](v T) string {\n\t$if %s {\n\t\treturn 'yes'\n\t} $else {\n\t\treturn 'no'\n\t}\n}" % cond
LB = '\n\tprintln(lib.run(lib.Ban{}))'
UN = 'struct Under {\n\tn int\n}\n\ntype NAME = Under'
# reflection forms of a condition
for nm, c in (('typ', 'T.typ is Ban'), ('typeof', 'typeof[T]() is Ban'), ('typeof_typ', 'typeof[T]().typ is Ban'), ('typeof_unal', 'typeof[T]().unaliased_typ is Ban'),
              ('typeof_idx', 'typeof[T]().idx == typeof[Ban]().idx'), ('sizeof', 'sizeof(T) == 4'), ('unal_guard', 'T.unaliased_typ is Guard'),
              ('in', 'T in [Ban, string]'), ('notin', 'T !in [Ban, string]'), ('not', 'T !is Ban'), ('list', 'T is []Ban'), ('group', 'T is $struct')):
    y('v3_ct_' + nm, ONE, ask(c), P1 + LB)
    y('v3_ctal_' + nm, UN, ask(c), '\tprintln(lib.run(NAME(Under{ n: 7 })))' + LB)
    y('v3_ctint_' + nm, 'type NAME = int', ask(c), '\tprintln(lib.run(NAME(7)))' + LB)
y('v3_payload', ONE, ask('T.unaliased_typ.payload_type == typeof[Ban]().idx'), '\tprintln(lib.run(?NAME(NAME{})))\n\tprintln(lib.run(?lib.Ban(lib.Ban{})))')
# an alias of main for the type of lib that has the same name
SAME = 'type NAME = lib.Ban'
PS = "\tprintln(lib.run(NAME(lib.Ban{ reason: 'r' })))" + LB
BOX = "\ti := Invoker(Bound[T]{\n\t\tproto: v\n\t})\n"
y('v3_same_ct', SAME, ask('T is Ban'), PS)
y('v3_same_unal', SAME, ask('T.unaliased_typ is Ban'), PS)
y('v3_same_guard', SAME, "pub fn run[T](v T) string {\n\t$if T is Guard {\n\t\treturn v.check()\n\t} $else {\n\t\treturn 'no'\n\t}\n}", PS)
y('v3_same_is', SAME, "pub fn run[T](v T) string {\n" + BOX + "\treturn '${i is Bound[T]} ${i !is Bound[T]}'\n}", PS)
y('v3_same_match', SAME, "pub fn run[T](v T) string {\n" + BOX + "\treturn match i {\n\t\tBound[T] { i.proto.reason }\n\t\telse { 'none' }\n\t}\n}", PS)
y('v3_same_any', SAME, "pub fn run[T](v T) string {\n\ta := Any(v)\n\treturn '${a is T}'\n}", PS)
y('v3_same_sum', SAME + '\n\ntype Act = NAME | int', "pub fn run[S, T](s S, t T) string {\n\treturn '${s is T} ${s !is T}'\n}", '\tprintln(lib.run(Act(NAME(lib.Ban{})), NAME(lib.Ban{})))\n\tprintln(lib.run(Act(3), NAME(lib.Ban{})))')
y('v3_same_field', SAME + '\n\nstruct Par {\n\tx NAME\n}', "pub fn run[T](v T) string {\n\tmut o := ''\n\t$for f in T.fields {\n\t\t$if f.typ is Ban {\n\t\t\to += 'ban'\n\t\t}\n\t\t$if f.unaliased_typ is Ban {\n\t\t\to += 'unal'\n\t\t}\n\t\t$if f.typ is Guard {\n\t\t\to += v.$(f.name).check()\n\t\t}\n\t}\n\treturn o + '.'\n}", '\tprintln(lib.run(Par{}))')
# sum types of main
SA = "pub fn run[S, T](s S, t T) string {\n\treturn '${s is %s} ${s !is %s}'\n}"
TWO = "\tprintln(lib.run(Act(NAME{ n: 7 }), NAME{}))\n\tprintln(lib.run(Act(lib.Ban{ reason: 'r' }), NAME{}))\n\tprintln(lib.run(Act(NAME{ n: 7 }), lib.Ban{}))\n\tprintln(lib.run(Act(lib.Ban{ reason: 'r' }), lib.Ban{}))"
for nm, order in (('first', 'NAME | lib.Ban'), ('last', 'lib.Ban | NAME')):
    d = ONE + '\n\ntype Act = ' + order
    y('v3_two_' + nm, d, SA % ('T', 'T'), TWO)
    y('v3_two_literal_' + nm, d, SA % ('Ban', 'Ban'), TWO)
    y('v3_two_plain_' + nm, d, '', "\tfor s in [Act(NAME{ n: 7 }), Act(lib.Ban{ reason: 'r' })] {\n\t\tm := match s {\n\t\t\tNAME { 'main ${s.n}' }\n\t\t\tlib.Ban { 'lib ${s.reason}' }\n\t\t}\n\t\tprintln('${s is NAME} ${s is lib.Ban} ${m}')\n\t}")
    d = ONE + '\n\ntype Act = ' + order.replace('NAME', '[]NAME').replace('lib.Ban', '[]lib.Ban')
    y('v3_two_list_' + nm, d, SA % ('[]T', '[]T'), '\tprintln(lib.run(Act([NAME{ n: 7 }]), NAME{}))\n\tprintln(lib.run(Act([lib.Ban{}]), NAME{}))\n\tprintln(lib.run(Act([lib.Ban{}]), lib.Ban{}))')
    y('v3_two_list_plain_' + nm, d, '', "\tfor s in [Act([NAME{ n: 7 }]), Act([lib.Ban{}])] {\n\t\tprintln('${s is []NAME} ${s is []lib.Ban}')\n\t}")
y('v3_sum_fn', ONE + '\n\nfn count(b NAME) int {\n\treturn b.n\n}\n\ntype Act = fn (NAME) int | int', SA % ('fn (T) int', 'fn (T) int'), '\tprintln(lib.run(Act(count), NAME{}))\n\tprintln(lib.run(Act(3), NAME{}))')
y('v3_sum_listalias', ONE + '\n\ntype List = []NAME\ntype Act = List | int', SA % ('[]T', '[]T'), '\tprintln(lib.run(Act(List([NAME{ n: 7 }])), NAME{}))\n\tprintln(lib.run(Act(3), NAME{}))')
y('v3_sum_ofalias', 'type NAME = int\ntype Act = []NAME | string', SA % ('[]T', '[]T'), "\tprintln(lib.run(Act([NAME(7)]), NAME(1)))\n\tprintln(lib.run(Act('a'), NAME(1)))")
y('v3_sum_alias', UN + '\ntype Act = NAME | string', SA % ('T', 'T'), "\tprintln(lib.run(Act(NAME(Under{ n: 7 })), NAME(Under{})))\n\tprintln(lib.run(Act('a'), NAME(Under{})))")
y('v3_sum_sel', 'import other\n\n' + ONE + '\n\ntype Act = other.Bound[NAME] | int', "pub fn run[S, T](s S, t T) string {\n\tm := match s {\n\t\tother.Bound[T] { 'm' }\n\t\telse { 'none' }\n\t}\n\treturn '${s is other.Bound[T]} ${m}'\n}", '\tprintln(lib.run(Act(other.Bound[NAME]{ proto: NAME{ n: 7 } }), NAME{}))\n\tprintln(lib.run(Act(3), NAME{}))', other=OTHER, imp='import other')
y('v3_sum_box', ONE + '\n\ntype Act = lib.Bound[NAME] | lib.Pair[NAME, int] | int', "pub fn run[S, T](s S, t T) string {\n\treturn match s {\n\t\tBound[T] { 'b ' + desc(s.proto) }\n\t\tPair[T, int] { 'p ' + desc(s.a) }\n\t\telse { 'none' }\n\t}\n}", '\tprintln(lib.run(Act(lib.Bound[NAME]{ proto: NAME{ n: 7 } }), NAME{}))\n\tprintln(lib.run(Act(lib.Pair[NAME, int]{ a: NAME{ n: 8 } }), NAME{}))\n\tprintln(lib.run(Act(3), NAME{}))')
# match arms that use the value
y('v3_match_nested', ONE, "pub fn run[T](v T) string {\n\ti := Invoker(Bound[Bound[T]]{\n\t\tproto: Bound[T]{\n\t\t\tproto: v\n\t\t}\n\t})\n\treturn match i {\n\t\tBound[Bound[T]] { desc(i.proto.proto) }\n\t\telse { 'none' }\n\t}\n}", P1)
y('v3_match_pair', ONE, "pub fn run[T](v T) string {\n\ti := Invoker(Pair[int, T]{\n\t\ta: 1\n\t\tb: v\n\t})\n\treturn match i {\n\t\tPair[T, int] { desc(i.a) }\n\t\tPair[int, T] { 'b ' + desc(i.b) }\n\t\telse { 'none' }\n\t}\n}", P1)
y('v3_match_method', ONE, "pub fn run[T](v T) string {\n" + BOX + "\tmatch i {\n\t\tBound[T] { return i.invoke() + desc(keep(i.proto)) }\n\t\telse { return 'none' }\n\t}\n}", P1)
y('v3_match_selown', ONE, "pub fn run[T](v T) string {\n\ti := Invoker(other.Bound[T]{\n\t\tproto: v\n\t})\n\treturn match i {\n\t\tother.Bound[Ban] { 'lib ' + i.proto.reason }\n\t\tother.Bound[T] { 'm ' + desc(i.proto) }\n\t\telse { 'none' }\n\t}\n}", P1, other=OTHER, imp='import other')
# variants
VA = '\n\nstruct Kick {}\n\ntype Act = []NAME | NAME | Kick | lib.Ban | []lib.Ban'
y('v3_var_list', ONE + VA, "pub fn run[S](s S) string {\n\tmut o := ''\n\t$for x in S.variants {\n\t\t$if x.typ is []Ban {\n\t\t\to += 'list'\n\t\t} $else $if x.typ is Ban {\n\t\t\to += 'ban'\n\t\t}\n\t\to += '.'\n\t}\n\treturn o\n}", '\tprintln(lib.run(Act(Kick{})))')
y('v3_var_smart', ONE + '\n\nstruct Kick {}\n\ntype Act = NAME | Kick', "pub fn run[S](s S) string {\n\t$for x in S.variants {\n\t\tif s is x {\n\t\t\t$if s is Ban {\n\t\t\t\treturn 'lib'\n\t\t\t} $else {\n\t\t\t\treturn 'own'\n\t\t\t}\n\t\t}\n\t}\n\treturn 'none'\n}", '\tprintln(lib.run(Act(NAME{})))\n\tprintln(lib.run(Act(Kick{})))')
# methods of an alias of main
GC = "pub fn run[T](v T) string {\n\t$if T is Guard {\n\t\treturn v.check() + Guard(v).check()\n\t} $else {\n\t\treturn 'no'\n\t}\n}"
PU = '\tprintln(lib.run(NAME(Under{ n: 7 })))'
y('v3_al_method', UN + "\n\nfn (b NAME) check() string {\n\treturn 'mine'\n}", GC, PU)
y('v3_al_basemethod', UN + "\n\nfn (b Under) check() string {\n\treturn 'under'\n}", GC, PU)
y('v3_al_nomethod', UN, GC, PU)
y('v3_al_direct', UN, '', '\tprintln(NAME(Under{}).check())')
y('v3_al_generic', 'type NAME[T] = []T', ask('T is []int'), '\tprintln(lib.run(NAME[int]([1])))\n\tprintln(lib.run([1]))\n\tprintln(lib.run(3))', ban='pub struct Bax[T] {\n\tb T\n}\n\npub struct Ban {\npub:\n\treason string\n}')
y('v3_al_fn', 'type NAME = fn (int) int', "pub fn run[T](v T) string {\n" + BOX + "\tmut o := '${i is Bound[T]}'\n\t$if T is Guard {\n\t\to += ' guard'\n\t}\n\treturn o\n}", '\tprintln(lib.run(NAME(fn (n int) int {\n\t\treturn n\n\t})))')
BOXES = "pub fn run[T](v T) string {\n\ta := Any(v)\n\tb := Any(Ban{})\n\treturn '${a is T} ${b is T} ${a is Ban} ${b is Ban}'\n}"
y('v3_al_boxes', ONE + '\n\ntype Banned = NAME', BOXES, P1)
y('v3_al_target', UN + '\n\nstruct Other {}', BOXES, PU + '\n\tprintln(lib.run(Under{}))\n\tprintln(lib.run(Other{}))')
# the escaping of veb through a chain of aliases and a field
stdz('v3_veb_chain', "module main\n\nimport veb\n\ntype Comment = string\ntype NAME = Comment\n\nstruct Post {\n\ttext NAME\n}\n\nfn main() {\n\tp := Post{\n\t\ttext: NAME(Comment('<script>x</script>'))\n\t}\n\tprintln(veb.filter_html(p.text))\n\tprintln(veb.filter_html(Comment('<i>c</i>')))\n\tprintln(veb.filter_html(veb.raw('<b>ok</b>')))\n\tfor c in [NAME('<u>')] {\n\t\tprintln(veb.filter_html(c))\n\t}\n}\n", RH)
print('\n'.join(cells[first:]))
