Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143235;
	b=fjGVuEWbwpDmJbntw/tp8pT13QkEcpGKQWeGsCkXUFSAAsvE3CdmLaHK+V3FTZLK4gd7
	 r/wMeLy5zfEERvSetQaBKPjvSs2GmAAuBD+7CTyf9cUXMjpCLEsF57lHRZjPs9nDF9RAx
	 uVdeGhk5LIWmrl2l8l21258Kohd8/AOQvEZgVDG53tunW+LwQ4TFiEp+2Illfo15Sujgm
	 Su0KL9vrqJRwxp+8DeU3XRXrdfcZJ9Y5A2UM4mAMIcgLwbrnV815YxwYawY8cm/VU/Y1h
	 EzHRfeskAZpKtf+uyqpsR/Vtsx8W2u7SDWeazlvWhXXdfLnOLlV1kTG6bd2OimXO9eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143235;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version:X-Virus-Scanned:X-Virus-Status:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=TlLJZMSLgEdfb8CY4oUnUQP01ChTFeDKMMfr2qlX4ec=;
	b=pwp9yZT7QseAcMyLUeoNInOkKxL/uZtbw5LfT/dEqbTxgJ7nbNFaqknRelbyb1pdHcjy
	 u5LArjSLZvWOg2VX0en2Bt4132zZ+0rAndqss1/JApMc5y3UnonN+YF1TTHban1w6BGqO
	 GDnIlHH2D8nkND+ENoPOReQbfSXwF9B18qVL/EQGMkUNhda06GL1UrqHXviROH+GoBsgl
	 /+qaRxerL6rEahoBZM/03vPrZ+z8V9z5sFqvc1BZMdmDk3S27FPx3Iz5/Sa0PckXZY/Sv
	 pI+BoP4uPLSLxHbrXy3+w9eosW6SmwazkWA5RZNLnWKTyJZCc/QtZiMIKJgEQjC9JUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morknet.de;
	spf=pass smtp.mailfrom=morknet.de;
	dkim=pass header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=N7YsPKAy;
	arc=none smtp.remote-ip=217.72.192.74
Received: from mout.kundenserver.de (mout.kundenserver.de [217.72.192.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD178606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 16:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD178606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morknet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morknet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=N7YsPKAy
DKIM2-Signature:  i=1; m=1; t=1796143226;
 mf=PGxpbnV4LWRldkBtb3JrbmV0LmRlPg==;
 rt=PGxpbnV4LWlucHV0QHZnZXIua2VybmVsLm9yZz4=;
 d=morknet.de;
 s=s1-ionos:rsa-sha256:mIREZ/BA4Q3/xehXI+mN/BMQ56fK
   rPpq6DDU75+GvB9ITQSuy/HkkmYf3AffqULqu7EoW38lvL/hIIAyRxb7zC8q+d0Qtj31hlSiKdo
   oHD+UujakjN+L0al780DWrh6feEp4C+vRZ+43gauZcpub13VBrHBKfLZXQM4QOPheBocEi2qxIl
   W3VY+zScCP7/jmnyDWqAkQGEwgCa5wZxYV1ODaxN+hKyqGQeCSqfWVBS9aO39TaG0MTsQCGuciZ
   LHjCndc4yyywcaLhZ55dOokgrpNYwWXDCpDo6vA+2ugjxfqoxL0eowqwvmnMEvs3XJSmHs0wRKB
   TTuQqpEKmMPU2A==;
Message-Instance:  m=1;
 h=sha256:
   3uZrQSnoRr661+ib/LRaXdKoYiQl9xB629E9aN6I6n4=:
   ZavGdF7EflcH5iTC9QgqeMlrznH01UX4wLuCVD39Iek=,
  sha512:
   gOA2qte6EdDkZtx+n+qHy5qelqMgxf0a2NWyo+TVhLWiqf1YxL7G63Y+Q0sg+0SRMYF1c0YSTGwoFon6gqCLYg==:
   XbqMsXSc2j3Q1sBggZMMlC6rmPWvuf1+moYeU+u6izYOs0yvvwnP4wMIsZYL5vklNXInSAfmgJCkFezvLQplrg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morknet.de;
	s=s1-ionos; t=1796143226; x=1796748026; i=linux-dev@morknet.de;
	bh=TlLJZMSLgEdfb8CY4oUnUQP01ChTFeDKMMfr2qlX4ec=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=N7YsPKAyqTCV5Em3yoGgFhpQ/KjYoAnCwKvAF7uzgOwGXo6Ww1z3rPSWfzucozEM
	 +7PoRNnrX48WDbh1As4uD0JXkcWwixQTW3SNRUoIq9V951C2w5PMz2w2XheyY5XmA
	 4sqK5O0uXDguBfqE3XZRnMDJ3LTe7XSpWHOZNfK2dlMgUV1Gn9q6U2Ga3w5N7napv
	 JU/YhDTKNaU5hVbii9KGjFQcXoK6IADWw9IG166KqNpTvZT/H4NCA4VqMQGMwzVVZ
	 d1E7Do3RvTK7Ln8iN1z2jd7vBTBclp1uDZ2Iz4WTFhU6+hKyvDryF3izpLaaboVej
	 pK63cQBZKS0KqjsEvA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue108
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1MXGzQ-1xzG4d48ti-00VKZi; Tue, 01
 Dec 2026 17:40:26 +0100
Received: from sagittarius.morknet.de (sagittarius.morknet.de [192.168.19.11])
	by mail.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B1GeOUP3583116
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 1 Dec 2026 17:40:24 +0100
Received: from sagittarius.morknet.de (localhost [127.0.0.1])
	by sagittarius.morknet.de (8.18.1/8.18.1) with ESMTP id 6B1GeOmA1170165;
	Tue, 1 Dec 2026 17:40:24 +0100
From: "Steffen A. Mork" <linux-dev@morknet.de>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        "Steffen A. Mork" <linux-dev@morknet.de>
Subject: [PATCH v2] input: amikbd: fix scancode to key code conversion
Date: Tue,  1 Dec 2026 17:40:21 +0100
Message-ID: <20261201164021.1170152-1-linux-dev@morknet.de>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 1.5.4 at scorpius
X-Virus-Status: Clean
X-Provags-ID: V03:K1:zMnfEmNpHRoxVAopVhRbyvPrpl1i48g0dknanEi41lyFsgqBvg9
 715FbuwLuXPF+iVn6z5CtN6XDg9k6NnHvIArTPseboZr2I5duYfhQW3l5LJ8W8DvCxLZ04w
 ADCt9HB5sgMSI1cUJuwULEP9ATD3KKQOl2qqexsfj1dMs523LR4wurncDV+r/veuH7ZDsSt
 ePYQdH89b2+fvZKNySpmQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:pRZYgSUTiFQ=;Qll8GDXE38oEoKZ4Om3o//M9ecA
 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

Previously the amikbd.c driver passed raw Amiga keyboard scancodes via
input_report_key(). As a result incorrect key codes were transmitted to
libinput and the input event framework, while a remapping was
simultaneously being performed for the VT console via
amikbd_init_console_keymaps().

This patch corrects the transmission of these scancodes by ensuring that
the proper Linux key codes are passed to input_report_key() instead.
Consequently, the remapping for the console is no longer necessary.

The Atari keyboard driver atakbd.c served as a reference for implementing
this fix.

Tested-by: Steffen A. Mork <linux-dev@morknet.de> # native Amiga 2000
Tested-by: Steffen A. Mork <linux-dev@morknet.de> # FS-UAE virtual Amiga 3=
000
Fixes: 5fa28ea42f28 ("[PATCH] m68k: restore amikbd compatibility with 2.4"=
)
Signed-off-by: Steffen A. Mork <linux-dev@morknet.de>
=2D--
Changes in v2:
- Fix conditional compile issues.
=2D--
 drivers/input/keyboard/amikbd.c | 47 +++++++++------------------------
 1 file changed, 12 insertions(+), 35 deletions(-)

diff --git a/drivers/input/keyboard/amikbd.c b/drivers/input/keyboard/amik=
bd.c
index ecfae0b0b6aa..02efa9ddd719 100644
=2D-- a/drivers/input/keyboard/amikbd.c
+++ b/drivers/input/keyboard/amikbd.c
@@ -26,8 +26,7 @@ MODULE_AUTHOR("Vojtech Pavlik <vojtech@ucw.cz>");
 MODULE_DESCRIPTION("Amiga keyboard driver");
 MODULE_LICENSE("GPL");
=20
-#ifdef CONFIG_VT
-static unsigned char amikbd_keycode[0x78] __initdata =3D {
+static unsigned short amikbd_keycode[0x78] =3D {
 	[0]	 =3D KEY_GRAVE,
 	[1]	 =3D KEY_1,
 	[2]	 =3D KEY_2,
@@ -126,32 +125,6 @@ static unsigned char amikbd_keycode[0x78] __initdata =
=3D {
 	[103]	 =3D KEY_RIGHTMETA
 };
=20
-static void __init amikbd_init_console_keymaps(void)
-{
-	/* We can spare 512 bytes on stack for temp_map in init path. */
-	unsigned short temp_map[NR_KEYS];
-	int i, j;
-
-	for (i =3D 0; i < MAX_NR_KEYMAPS; i++) {
-		if (!key_maps[i])
-			continue;
-		memset(temp_map, 0, sizeof(temp_map));
-		for (j =3D 0; j < 0x78; j++) {
-			if (!amikbd_keycode[j])
-				continue;
-			temp_map[j] =3D key_maps[i][amikbd_keycode[j]];
-		}
-		for (j =3D 0; j < NR_KEYS; j++) {
-			if (!temp_map[j])
-				temp_map[j] =3D 0xf200;
-		}
-		memcpy(key_maps[i], temp_map, sizeof(temp_map));
-	}
-}
-#else /* !CONFIG_VT */
-static inline void amikbd_init_console_keymaps(void) {}
-#endif /* !CONFIG_VT */
-
 static const char *amikbd_messages[8] =3D {
 	[0] =3D KERN_ALERT "amikbd: Ctrl-Amiga-Amiga reset warning!!\n",
 	[1] =3D KERN_WARNING "amikbd: keyboard lost sync\n",
@@ -177,11 +150,13 @@ static irqreturn_t amikbd_interrupt(int irq, void *d=
ata)
 	scancode >>=3D 1;
=20
 	if (scancode < 0x78) {		/* scancodes < 0x78 are keys */
+		const unsigned short keycode =3D amikbd_keycode[scancode];
+
 		if (scancode =3D=3D 98) {	/* CapsLock is a toggle switch key on Amiga *=
/
-			input_report_key(dev, scancode, 1);
-			input_report_key(dev, scancode, 0);
+			input_report_key(dev, keycode, 1);
+			input_report_key(dev, keycode, 0);
 		} else {
-			input_report_key(dev, scancode, down);
+			input_report_key(dev, keycode, down);
 		}
=20
 		input_sync(dev);
@@ -210,11 +185,13 @@ static int __init amikbd_probe(struct platform_devic=
e *pdev)
 	dev->id.version =3D 0x0100;
=20
 	dev->evbit[0] =3D BIT_MASK(EV_KEY) | BIT_MASK(EV_REP);
+	dev->keycode =3D amikbd_keycode;
+	dev->keycodesize =3D sizeof(amikbd_keycode[0]);
+	dev->keycodemax =3D ARRAY_SIZE(amikbd_keycode);
=20
-	for (i =3D 0; i < 0x78; i++)
-		set_bit(i, dev->keybit);
-
-	amikbd_init_console_keymaps();
+	for (i =3D 0; i < dev->keycodemax; i++)
+		if (amikbd_keycode[i])
+			set_bit(amikbd_keycode[i], dev->keybit);
=20
 	ciaa.cra &=3D ~0x41;	 /* serial data in, turn off TA */
 	err =3D devm_request_irq(&pdev->dev, IRQ_AMIGA_CIAA_SP, amikbd_interrupt=
,
=2D-=20
2.43.0

