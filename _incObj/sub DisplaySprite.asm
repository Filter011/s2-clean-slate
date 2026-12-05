priority0:	equ	Object_Display_Lists|0<<7
priority1:	equ	Object_Display_Lists|1<<7
priority2:	equ	Object_Display_Lists|2<<7
priority3:	equ	Object_Display_Lists|3<<7
priority4:	equ	Object_Display_Lists|4<<7
priority5:	equ	Object_Display_Lists|5<<7
priority6:	equ	Object_Display_Lists|6<<7
priority7:	equ	Object_Display_Lists|7<<7

; ---------------------------------------------------------------------------
; Subroutine to display a sprite/object, when a0 is the object RAM
; ---------------------------------------------------------------------------

; sub_164F4:
DisplaySprite:
	movea.w	priority(a0),a1
	move.w	(a1),d0
	addq.b	#2,d0
	bmi.s	.return
	move.w	d0,(a1)
	move.w	a0,(a1,d0.w)

.return:
	rts
; End of function DisplaySprite

; ---------------------------------------------------------------------------
; Subroutine to display a sprite/object, when a1 is the object RAM
; ---------------------------------------------------------------------------

; sub_16512:
DisplaySprite2:
	movea.w	priority(a1),a2
	move.w	(a2),d0
	addq.b	#2,d0
	bmi.s	.return
	move.w	d0,(a2)
	move.w	a1,(a2,d0.w)

.return:
	rts
; End of function DisplaySprite2

; ---------------------------------------------------------------------------
; Subroutine to display a sprite/object, when a0 is the object RAM
; and d0 is already priority*$80
; ---------------------------------------------------------------------------

; loc_16530:
DisplaySprite3:
	movea.w	d0,a1
	move.w	(a1),d0
	addq.b	#2,d0
	bmi.s	.return
	move.w	d0,(a1)
	move.w	a0,(a1,d0.w)

.return:
	rts
