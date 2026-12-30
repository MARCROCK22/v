struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn (h Holder[T]) m0[U](_ U) string {
	return '0 ${T.name} ${U.name}'
}

fn r0[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m0[A]
	g := k.m0[A]
	e := h.m1[int]
	mut n := 0
	if f(a) == '0 ${name} ${name}' {
		n++
	}
	if g(a) == '0 bool ${name}' {
		n++
	}
	if e(1) == '1 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m1[U](_ U) string {
	return '1 ${T.name} ${U.name}'
}

fn r1[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m1[A]
	g := k.m1[A]
	e := h.m2[int]
	mut n := 0
	if f(a) == '1 ${name} ${name}' {
		n++
	}
	if g(a) == '1 bool ${name}' {
		n++
	}
	if e(1) == '2 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m2[U](_ U) string {
	return '2 ${T.name} ${U.name}'
}

fn r2[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m2[A]
	g := k.m2[A]
	e := h.m3[int]
	mut n := 0
	if f(a) == '2 ${name} ${name}' {
		n++
	}
	if g(a) == '2 bool ${name}' {
		n++
	}
	if e(1) == '3 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m3[U](_ U) string {
	return '3 ${T.name} ${U.name}'
}

fn r3[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m3[A]
	g := k.m3[A]
	e := h.m4[int]
	mut n := 0
	if f(a) == '3 ${name} ${name}' {
		n++
	}
	if g(a) == '3 bool ${name}' {
		n++
	}
	if e(1) == '4 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m4[U](_ U) string {
	return '4 ${T.name} ${U.name}'
}

fn r4[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m4[A]
	g := k.m4[A]
	e := h.m5[int]
	mut n := 0
	if f(a) == '4 ${name} ${name}' {
		n++
	}
	if g(a) == '4 bool ${name}' {
		n++
	}
	if e(1) == '5 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m5[U](_ U) string {
	return '5 ${T.name} ${U.name}'
}

fn r5[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m5[A]
	g := k.m5[A]
	e := h.m6[int]
	mut n := 0
	if f(a) == '5 ${name} ${name}' {
		n++
	}
	if g(a) == '5 bool ${name}' {
		n++
	}
	if e(1) == '6 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m6[U](_ U) string {
	return '6 ${T.name} ${U.name}'
}

fn r6[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m6[A]
	g := k.m6[A]
	e := h.m7[int]
	mut n := 0
	if f(a) == '6 ${name} ${name}' {
		n++
	}
	if g(a) == '6 bool ${name}' {
		n++
	}
	if e(1) == '7 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m7[U](_ U) string {
	return '7 ${T.name} ${U.name}'
}

fn r7[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m7[A]
	g := k.m7[A]
	e := h.m8[int]
	mut n := 0
	if f(a) == '7 ${name} ${name}' {
		n++
	}
	if g(a) == '7 bool ${name}' {
		n++
	}
	if e(1) == '8 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m8[U](_ U) string {
	return '8 ${T.name} ${U.name}'
}

fn r8[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m8[A]
	g := k.m8[A]
	e := h.m9[int]
	mut n := 0
	if f(a) == '8 ${name} ${name}' {
		n++
	}
	if g(a) == '8 bool ${name}' {
		n++
	}
	if e(1) == '9 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m9[U](_ U) string {
	return '9 ${T.name} ${U.name}'
}

fn r9[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m9[A]
	g := k.m9[A]
	e := h.m10[int]
	mut n := 0
	if f(a) == '9 ${name} ${name}' {
		n++
	}
	if g(a) == '9 bool ${name}' {
		n++
	}
	if e(1) == '10 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m10[U](_ U) string {
	return '10 ${T.name} ${U.name}'
}

fn r10[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m10[A]
	g := k.m10[A]
	e := h.m11[int]
	mut n := 0
	if f(a) == '10 ${name} ${name}' {
		n++
	}
	if g(a) == '10 bool ${name}' {
		n++
	}
	if e(1) == '11 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m11[U](_ U) string {
	return '11 ${T.name} ${U.name}'
}

fn r11[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m11[A]
	g := k.m11[A]
	e := h.m12[int]
	mut n := 0
	if f(a) == '11 ${name} ${name}' {
		n++
	}
	if g(a) == '11 bool ${name}' {
		n++
	}
	if e(1) == '12 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m12[U](_ U) string {
	return '12 ${T.name} ${U.name}'
}

fn r12[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m12[A]
	g := k.m12[A]
	e := h.m13[int]
	mut n := 0
	if f(a) == '12 ${name} ${name}' {
		n++
	}
	if g(a) == '12 bool ${name}' {
		n++
	}
	if e(1) == '13 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m13[U](_ U) string {
	return '13 ${T.name} ${U.name}'
}

fn r13[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m13[A]
	g := k.m13[A]
	e := h.m14[int]
	mut n := 0
	if f(a) == '13 ${name} ${name}' {
		n++
	}
	if g(a) == '13 bool ${name}' {
		n++
	}
	if e(1) == '14 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m14[U](_ U) string {
	return '14 ${T.name} ${U.name}'
}

fn r14[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m14[A]
	g := k.m14[A]
	e := h.m15[int]
	mut n := 0
	if f(a) == '14 ${name} ${name}' {
		n++
	}
	if g(a) == '14 bool ${name}' {
		n++
	}
	if e(1) == '15 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m15[U](_ U) string {
	return '15 ${T.name} ${U.name}'
}

fn r15[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m15[A]
	g := k.m15[A]
	e := h.m16[int]
	mut n := 0
	if f(a) == '15 ${name} ${name}' {
		n++
	}
	if g(a) == '15 bool ${name}' {
		n++
	}
	if e(1) == '16 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m16[U](_ U) string {
	return '16 ${T.name} ${U.name}'
}

fn r16[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m16[A]
	g := k.m16[A]
	e := h.m17[int]
	mut n := 0
	if f(a) == '16 ${name} ${name}' {
		n++
	}
	if g(a) == '16 bool ${name}' {
		n++
	}
	if e(1) == '17 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m17[U](_ U) string {
	return '17 ${T.name} ${U.name}'
}

fn r17[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m17[A]
	g := k.m17[A]
	e := h.m18[int]
	mut n := 0
	if f(a) == '17 ${name} ${name}' {
		n++
	}
	if g(a) == '17 bool ${name}' {
		n++
	}
	if e(1) == '18 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m18[U](_ U) string {
	return '18 ${T.name} ${U.name}'
}

fn r18[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m18[A]
	g := k.m18[A]
	e := h.m19[int]
	mut n := 0
	if f(a) == '18 ${name} ${name}' {
		n++
	}
	if g(a) == '18 bool ${name}' {
		n++
	}
	if e(1) == '19 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m19[U](_ U) string {
	return '19 ${T.name} ${U.name}'
}

fn r19[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m19[A]
	g := k.m19[A]
	e := h.m20[int]
	mut n := 0
	if f(a) == '19 ${name} ${name}' {
		n++
	}
	if g(a) == '19 bool ${name}' {
		n++
	}
	if e(1) == '20 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m20[U](_ U) string {
	return '20 ${T.name} ${U.name}'
}

fn r20[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m20[A]
	g := k.m20[A]
	e := h.m21[int]
	mut n := 0
	if f(a) == '20 ${name} ${name}' {
		n++
	}
	if g(a) == '20 bool ${name}' {
		n++
	}
	if e(1) == '21 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m21[U](_ U) string {
	return '21 ${T.name} ${U.name}'
}

fn r21[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m21[A]
	g := k.m21[A]
	e := h.m22[int]
	mut n := 0
	if f(a) == '21 ${name} ${name}' {
		n++
	}
	if g(a) == '21 bool ${name}' {
		n++
	}
	if e(1) == '22 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m22[U](_ U) string {
	return '22 ${T.name} ${U.name}'
}

fn r22[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m22[A]
	g := k.m22[A]
	e := h.m23[int]
	mut n := 0
	if f(a) == '22 ${name} ${name}' {
		n++
	}
	if g(a) == '22 bool ${name}' {
		n++
	}
	if e(1) == '23 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m23[U](_ U) string {
	return '23 ${T.name} ${U.name}'
}

fn r23[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m23[A]
	g := k.m23[A]
	e := h.m24[int]
	mut n := 0
	if f(a) == '23 ${name} ${name}' {
		n++
	}
	if g(a) == '23 bool ${name}' {
		n++
	}
	if e(1) == '24 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m24[U](_ U) string {
	return '24 ${T.name} ${U.name}'
}

fn r24[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m24[A]
	g := k.m24[A]
	e := h.m25[int]
	mut n := 0
	if f(a) == '24 ${name} ${name}' {
		n++
	}
	if g(a) == '24 bool ${name}' {
		n++
	}
	if e(1) == '25 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m25[U](_ U) string {
	return '25 ${T.name} ${U.name}'
}

fn r25[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m25[A]
	g := k.m25[A]
	e := h.m26[int]
	mut n := 0
	if f(a) == '25 ${name} ${name}' {
		n++
	}
	if g(a) == '25 bool ${name}' {
		n++
	}
	if e(1) == '26 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m26[U](_ U) string {
	return '26 ${T.name} ${U.name}'
}

fn r26[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m26[A]
	g := k.m26[A]
	e := h.m27[int]
	mut n := 0
	if f(a) == '26 ${name} ${name}' {
		n++
	}
	if g(a) == '26 bool ${name}' {
		n++
	}
	if e(1) == '27 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m27[U](_ U) string {
	return '27 ${T.name} ${U.name}'
}

fn r27[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m27[A]
	g := k.m27[A]
	e := h.m28[int]
	mut n := 0
	if f(a) == '27 ${name} ${name}' {
		n++
	}
	if g(a) == '27 bool ${name}' {
		n++
	}
	if e(1) == '28 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m28[U](_ U) string {
	return '28 ${T.name} ${U.name}'
}

fn r28[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m28[A]
	g := k.m28[A]
	e := h.m29[int]
	mut n := 0
	if f(a) == '28 ${name} ${name}' {
		n++
	}
	if g(a) == '28 bool ${name}' {
		n++
	}
	if e(1) == '29 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m29[U](_ U) string {
	return '29 ${T.name} ${U.name}'
}

fn r29[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m29[A]
	g := k.m29[A]
	e := h.m30[int]
	mut n := 0
	if f(a) == '29 ${name} ${name}' {
		n++
	}
	if g(a) == '29 bool ${name}' {
		n++
	}
	if e(1) == '30 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m30[U](_ U) string {
	return '30 ${T.name} ${U.name}'
}

fn r30[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m30[A]
	g := k.m30[A]
	e := h.m31[int]
	mut n := 0
	if f(a) == '30 ${name} ${name}' {
		n++
	}
	if g(a) == '30 bool ${name}' {
		n++
	}
	if e(1) == '31 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m31[U](_ U) string {
	return '31 ${T.name} ${U.name}'
}

fn r31[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m31[A]
	g := k.m31[A]
	e := h.m32[int]
	mut n := 0
	if f(a) == '31 ${name} ${name}' {
		n++
	}
	if g(a) == '31 bool ${name}' {
		n++
	}
	if e(1) == '32 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m32[U](_ U) string {
	return '32 ${T.name} ${U.name}'
}

fn r32[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m32[A]
	g := k.m32[A]
	e := h.m33[int]
	mut n := 0
	if f(a) == '32 ${name} ${name}' {
		n++
	}
	if g(a) == '32 bool ${name}' {
		n++
	}
	if e(1) == '33 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m33[U](_ U) string {
	return '33 ${T.name} ${U.name}'
}

fn r33[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m33[A]
	g := k.m33[A]
	e := h.m34[int]
	mut n := 0
	if f(a) == '33 ${name} ${name}' {
		n++
	}
	if g(a) == '33 bool ${name}' {
		n++
	}
	if e(1) == '34 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m34[U](_ U) string {
	return '34 ${T.name} ${U.name}'
}

fn r34[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m34[A]
	g := k.m34[A]
	e := h.m35[int]
	mut n := 0
	if f(a) == '34 ${name} ${name}' {
		n++
	}
	if g(a) == '34 bool ${name}' {
		n++
	}
	if e(1) == '35 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m35[U](_ U) string {
	return '35 ${T.name} ${U.name}'
}

fn r35[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m35[A]
	g := k.m35[A]
	e := h.m36[int]
	mut n := 0
	if f(a) == '35 ${name} ${name}' {
		n++
	}
	if g(a) == '35 bool ${name}' {
		n++
	}
	if e(1) == '36 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m36[U](_ U) string {
	return '36 ${T.name} ${U.name}'
}

fn r36[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m36[A]
	g := k.m36[A]
	e := h.m37[int]
	mut n := 0
	if f(a) == '36 ${name} ${name}' {
		n++
	}
	if g(a) == '36 bool ${name}' {
		n++
	}
	if e(1) == '37 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m37[U](_ U) string {
	return '37 ${T.name} ${U.name}'
}

fn r37[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m37[A]
	g := k.m37[A]
	e := h.m38[int]
	mut n := 0
	if f(a) == '37 ${name} ${name}' {
		n++
	}
	if g(a) == '37 bool ${name}' {
		n++
	}
	if e(1) == '38 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m38[U](_ U) string {
	return '38 ${T.name} ${U.name}'
}

fn r38[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m38[A]
	g := k.m38[A]
	e := h.m39[int]
	mut n := 0
	if f(a) == '38 ${name} ${name}' {
		n++
	}
	if g(a) == '38 bool ${name}' {
		n++
	}
	if e(1) == '39 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m39[U](_ U) string {
	return '39 ${T.name} ${U.name}'
}

fn r39[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m39[A]
	g := k.m39[A]
	e := h.m40[int]
	mut n := 0
	if f(a) == '39 ${name} ${name}' {
		n++
	}
	if g(a) == '39 bool ${name}' {
		n++
	}
	if e(1) == '40 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m40[U](_ U) string {
	return '40 ${T.name} ${U.name}'
}

fn r40[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m40[A]
	g := k.m40[A]
	e := h.m41[int]
	mut n := 0
	if f(a) == '40 ${name} ${name}' {
		n++
	}
	if g(a) == '40 bool ${name}' {
		n++
	}
	if e(1) == '41 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m41[U](_ U) string {
	return '41 ${T.name} ${U.name}'
}

fn r41[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m41[A]
	g := k.m41[A]
	e := h.m42[int]
	mut n := 0
	if f(a) == '41 ${name} ${name}' {
		n++
	}
	if g(a) == '41 bool ${name}' {
		n++
	}
	if e(1) == '42 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m42[U](_ U) string {
	return '42 ${T.name} ${U.name}'
}

fn r42[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m42[A]
	g := k.m42[A]
	e := h.m43[int]
	mut n := 0
	if f(a) == '42 ${name} ${name}' {
		n++
	}
	if g(a) == '42 bool ${name}' {
		n++
	}
	if e(1) == '43 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m43[U](_ U) string {
	return '43 ${T.name} ${U.name}'
}

fn r43[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m43[A]
	g := k.m43[A]
	e := h.m44[int]
	mut n := 0
	if f(a) == '43 ${name} ${name}' {
		n++
	}
	if g(a) == '43 bool ${name}' {
		n++
	}
	if e(1) == '44 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m44[U](_ U) string {
	return '44 ${T.name} ${U.name}'
}

fn r44[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m44[A]
	g := k.m44[A]
	e := h.m45[int]
	mut n := 0
	if f(a) == '44 ${name} ${name}' {
		n++
	}
	if g(a) == '44 bool ${name}' {
		n++
	}
	if e(1) == '45 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m45[U](_ U) string {
	return '45 ${T.name} ${U.name}'
}

fn r45[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m45[A]
	g := k.m45[A]
	e := h.m46[int]
	mut n := 0
	if f(a) == '45 ${name} ${name}' {
		n++
	}
	if g(a) == '45 bool ${name}' {
		n++
	}
	if e(1) == '46 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m46[U](_ U) string {
	return '46 ${T.name} ${U.name}'
}

fn r46[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m46[A]
	g := k.m46[A]
	e := h.m47[int]
	mut n := 0
	if f(a) == '46 ${name} ${name}' {
		n++
	}
	if g(a) == '46 bool ${name}' {
		n++
	}
	if e(1) == '47 ${name} int' {
		n++
	}
	return n
}

fn (h Holder[T]) m47[U](_ U) string {
	return '47 ${T.name} ${U.name}'
}

fn r47[A](a A, name string) int {
	h := Holder[A]{a}
	k := Holder[bool]{true}
	f := h.m47[A]
	g := k.m47[A]
	e := h.m0[int]
	mut n := 0
	if f(a) == '47 ${name} ${name}' {
		n++
	}
	if g(a) == '47 bool ${name}' {
		n++
	}
	if e(1) == '0 ${name} int' {
		n++
	}
	return n
}

fn main() {
	mut n := 0
	n += r0(1.5, 'f64') + r0('s', 'string') + r0(u8(1), 'u8') + r0([1], '[]int')
	n += r1(1.5, 'f64') + r1('s', 'string') + r1(u8(1), 'u8') + r1([1], '[]int')
	n += r2(1.5, 'f64') + r2('s', 'string') + r2(u8(1), 'u8') + r2([1], '[]int')
	n += r3(1.5, 'f64') + r3('s', 'string') + r3(u8(1), 'u8') + r3([1], '[]int')
	n += r4(1.5, 'f64') + r4('s', 'string') + r4(u8(1), 'u8') + r4([1], '[]int')
	n += r5(1.5, 'f64') + r5('s', 'string') + r5(u8(1), 'u8') + r5([1], '[]int')
	n += r6(1.5, 'f64') + r6('s', 'string') + r6(u8(1), 'u8') + r6([1], '[]int')
	n += r7(1.5, 'f64') + r7('s', 'string') + r7(u8(1), 'u8') + r7([1], '[]int')
	n += r8(1.5, 'f64') + r8('s', 'string') + r8(u8(1), 'u8') + r8([1], '[]int')
	n += r9(1.5, 'f64') + r9('s', 'string') + r9(u8(1), 'u8') + r9([1], '[]int')
	n += r10(1.5, 'f64') + r10('s', 'string') + r10(u8(1), 'u8') + r10([1], '[]int')
	n += r11(1.5, 'f64') + r11('s', 'string') + r11(u8(1), 'u8') + r11([1], '[]int')
	n += r12(1.5, 'f64') + r12('s', 'string') + r12(u8(1), 'u8') + r12([1], '[]int')
	n += r13(1.5, 'f64') + r13('s', 'string') + r13(u8(1), 'u8') + r13([1], '[]int')
	n += r14(1.5, 'f64') + r14('s', 'string') + r14(u8(1), 'u8') + r14([1], '[]int')
	n += r15(1.5, 'f64') + r15('s', 'string') + r15(u8(1), 'u8') + r15([1], '[]int')
	n += r16(1.5, 'f64') + r16('s', 'string') + r16(u8(1), 'u8') + r16([1], '[]int')
	n += r17(1.5, 'f64') + r17('s', 'string') + r17(u8(1), 'u8') + r17([1], '[]int')
	n += r18(1.5, 'f64') + r18('s', 'string') + r18(u8(1), 'u8') + r18([1], '[]int')
	n += r19(1.5, 'f64') + r19('s', 'string') + r19(u8(1), 'u8') + r19([1], '[]int')
	n += r20(1.5, 'f64') + r20('s', 'string') + r20(u8(1), 'u8') + r20([1], '[]int')
	n += r21(1.5, 'f64') + r21('s', 'string') + r21(u8(1), 'u8') + r21([1], '[]int')
	n += r22(1.5, 'f64') + r22('s', 'string') + r22(u8(1), 'u8') + r22([1], '[]int')
	n += r23(1.5, 'f64') + r23('s', 'string') + r23(u8(1), 'u8') + r23([1], '[]int')
	n += r24(1.5, 'f64') + r24('s', 'string') + r24(u8(1), 'u8') + r24([1], '[]int')
	n += r25(1.5, 'f64') + r25('s', 'string') + r25(u8(1), 'u8') + r25([1], '[]int')
	n += r26(1.5, 'f64') + r26('s', 'string') + r26(u8(1), 'u8') + r26([1], '[]int')
	n += r27(1.5, 'f64') + r27('s', 'string') + r27(u8(1), 'u8') + r27([1], '[]int')
	n += r28(1.5, 'f64') + r28('s', 'string') + r28(u8(1), 'u8') + r28([1], '[]int')
	n += r29(1.5, 'f64') + r29('s', 'string') + r29(u8(1), 'u8') + r29([1], '[]int')
	n += r30(1.5, 'f64') + r30('s', 'string') + r30(u8(1), 'u8') + r30([1], '[]int')
	n += r31(1.5, 'f64') + r31('s', 'string') + r31(u8(1), 'u8') + r31([1], '[]int')
	n += r32(1.5, 'f64') + r32('s', 'string') + r32(u8(1), 'u8') + r32([1], '[]int')
	n += r33(1.5, 'f64') + r33('s', 'string') + r33(u8(1), 'u8') + r33([1], '[]int')
	n += r34(1.5, 'f64') + r34('s', 'string') + r34(u8(1), 'u8') + r34([1], '[]int')
	n += r35(1.5, 'f64') + r35('s', 'string') + r35(u8(1), 'u8') + r35([1], '[]int')
	n += r36(1.5, 'f64') + r36('s', 'string') + r36(u8(1), 'u8') + r36([1], '[]int')
	n += r37(1.5, 'f64') + r37('s', 'string') + r37(u8(1), 'u8') + r37([1], '[]int')
	n += r38(1.5, 'f64') + r38('s', 'string') + r38(u8(1), 'u8') + r38([1], '[]int')
	n += r39(1.5, 'f64') + r39('s', 'string') + r39(u8(1), 'u8') + r39([1], '[]int')
	n += r40(1.5, 'f64') + r40('s', 'string') + r40(u8(1), 'u8') + r40([1], '[]int')
	n += r41(1.5, 'f64') + r41('s', 'string') + r41(u8(1), 'u8') + r41([1], '[]int')
	n += r42(1.5, 'f64') + r42('s', 'string') + r42(u8(1), 'u8') + r42([1], '[]int')
	n += r43(1.5, 'f64') + r43('s', 'string') + r43(u8(1), 'u8') + r43([1], '[]int')
	n += r44(1.5, 'f64') + r44('s', 'string') + r44(u8(1), 'u8') + r44([1], '[]int')
	n += r45(1.5, 'f64') + r45('s', 'string') + r45(u8(1), 'u8') + r45([1], '[]int')
	n += r46(1.5, 'f64') + r46('s', 'string') + r46(u8(1), 'u8') + r46([1], '[]int')
	n += r47(1.5, 'f64') + r47('s', 'string') + r47(u8(1), 'u8') + r47([1], '[]int')
	println(n)
}
