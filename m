Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629086;
	b=s6Tdx+P6y3tNs0n3aTRc2dHIgU/dr/4qMCsBhP/ZsDvni6953Utzx6ui8Mj8m8UUDvge
	 5xrRsEDQRoP4JbLdgoWHnUPwam1HM4c68JnMI64PgsaJ40cedjWi9zU5M65bmDRAzN+sc
	 i2B1NKdnupqjnQx42sCG+mU1xSqL5GiPfRiAfeue+L0VTIjti5cIWuerGAzemH0uqV2l5
	 uVlbZwO7p5zgL9iSPoiQtKkF0NcSCyMe/MD+SHH3v/EVAjfZ7Qg+g3NQCZ4WIa7VE+2J0
	 vTX+yFRu+8YxSbGG4pY9vNS7pRGE7xvKCt77xk7UN34P65HHYyMUFaGwMWzLi0rKd/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v8CU5gy7gaLZbk53BsSC46xiElnkP2ullI/9GetMM6E=;
	b=P18fGORYjT4JwfhaZcWj4P9ntfsArUwFgb1rT5g/P9Mid9dZ337CK5cXXXXY4XVbUqgl
	 R932kMRHURJmYO3Vskcf7b95keOiaXyea/o/nMWmVpnYI+sXiV2oWDggbhsCuFnEttCMs
	 puZvm0oPXE6GDxcHZkI3YHQ6aoWigeJIY2UAcOnw3WewnCRSt0JeTEz5rv1fgECijijae
	 +8fMa+hHz5T2UPImObqpwDGt2r/uWNqKG11zOlbEFlRcNNdiegkWGjt4KgT3FexAn7Rdk
	 O9MtffpLamvSmMV7KeZ+m4wGGcrTpSs+ttFKp8WSUb/14jdXB/cOlAcILKF5Z8gle7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKh+kKoO;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDE2606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 11:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDE2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKh+kKoO
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so1630144c88.1
        for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 03:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629085; x=1799233885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8CU5gy7gaLZbk53BsSC46xiElnkP2ullI/9GetMM6E=;
        b=kKh+kKoOQ6CetR2X58VsEu9fjEgRM2YbmTkbQn+vgj34kfTn31DJ18pxZXOPJCbiaa
         n1ZhifoW7U/iouNneFhoHB0vF7g2W0ODYTGwHW9T7apjV/3SFkkoutJoIcGxoegznOZ1
         vklokuvQFTDw6chqA7C5bDHjO5EgbokYkoWNbWZwWCA6IGG97r6WTgNYrBv2BM063Nx0
         fDlarkKoXDoHrrZnmLs1eWzvnWuA4DZc0XlVJYCKz5TO1WaqnDUQiQSMzjHF27ZrxED2
         ka7xcdH0UEpHyPHpNXc3UuHZwMpkrAIvdbGijY6B2RnaOzaoD1EXndczKVtgR/ynlv3L
         P17A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629085; x=1799233885;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v8CU5gy7gaLZbk53BsSC46xiElnkP2ullI/9GetMM6E=;
        b=K22d18ODbUiACzNT0G/kWOWJqiwgzKyC3rwr+4W6Bz9r+oRejkfpLKTpiqFmf10ph2
         7miW+fy3HpMvNcfSAnguzZ8FbHMZ7kEpBAANzLG9KsK1mLAjXAkQZ7giAbndwNfGLzIO
         tOP1/6Nz9gD6CVsmj29dRlhDQ1Q0yoybbhy0mFqIEVBpjDLUTniQDlQwK1n23+5VIjap
         PEHRvUttK0cgnXoOWKcu+dKjcXODCq6hRZ5sAU5IGI2omXeKg3pGGxwLtJbRRmRrWSL7
         36ZzA/EbvSsTF9b7jSzMN+Mpl/zxZdDDUx3mbxNYsAvFwyOGBGxB5RF0lHGRYwznQAK+
         DIVQ==
X-Forwarded-Encrypted: i=1; AL+hErE+eYb4LSkyU9uLv6W+HGkwXsrvc/q+652whkIQBbFSez5/MuAJbYy2kMUBWOLH6V/wyR9xV8gb3XHZng==@vger.kernel.org
X-Gm-Message-State: AB4q+uFA6QhJboQllMcOpW0z2NTg2I88Y6I6lrEyxklabrYWfwIwB2IT
	QSQWCIC0J1VDm4h0KZ1FiBm7FZ5RTCXg38Jg7aKGec7+lqyONDD9n5UH
X-Gm-Gg: AZFdTZenzfmtNjNoq58xETKK45W+Jmd8oUyIz+slpLE9MTkkG8J5KcS8ORWVlG3rStz
	J9hOnrDaNQy+dlz4AIjCLERWdE7MFQger1YBDKZAbubL3OXU32wgiDp1414FU1ZLce+lgcZwgsV
	VcdA98pl0aEyN0dVlO60iDpBDSevUJzdACRnQ/TDxw43uKHmEw+k3jcXKZ4aXXev+VkUg+xjHt+
	BoP/bGp7Q1oOGFzAEGW34GMkpdxaS6Bhqzm3uEi8HqN4yrSgN0VEZU6cdYeAsNqhO/dnZN14S8Z
	tIAsQMb3WTNhssB9YRSD2fx/0wDfy/mFT5KyVl0jkcnda99lBhejLrtUKjhBgS3sk+0/HTSC0WB
	1KzS7gJoQ+M0TyKzTNpTWRUEA8WL4lt72KupiJK30v3rbIDDnEzNI/1b71g4DVeKhJcTsVApe1e
	8qDQQSnqY+60lx0JHBR/Ny33mKcSA3yfPLOeiCCiJVBnqH8/HNGTXlChnSCwKwM+vd6Q3a/Xaft
	Ldu51g8JFEqYuvcEhWBtaZUy6mZWzmN1YFzV8kdyy8jdwmKCCe9arUV0J/UIQbaN50h5mr7tTMs
	3LY3nyqg+mXfVpxks4o4n3+ClkLyt9P7t+IGYw61nVL6pIJRVRC83Q+hOGq0cSvFmapcrxn7UvL
	xR4cZHmhclwSo/Y2I+6NhZMLqlDCk24zgOktjxGdeq3GwTcxw5Wz7dNSkhvyfFbKS1FyVjBxlcL
	FIrNdkS73liGq+T+HJyGwTOxCdQ42AL+yKwef3KK4wF5vh5UYcuh5vDzTKSDxeSPBHYmepM5hWO
	rCbZf1ILyFBbgDIKO5LwVzzvrzg36sK9YJWXw==
X-Received: by 2002:a05:701b:4586:20b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1c9b94df411mr24582443c88.31.1798629085189;
        Wed, 30 Dec 2026 03:11:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (200-149-63-10.user3p.vtal.net.br. [200.149.63.10])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm95302880c88.3.2026.12.30.03.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:11:24 -0800 (PST)
From: Gabriel Aguiar <gabrielaguiar96@gmail.com>
Date: Wed, 30 Dec 2026 08:11:21 -0300
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Guillaume Casal <guillaume.casal.42@gmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] Input: xpad - support the trigger motors of Xbox One controllers
Message-ID: <20261230-ff-trigger-rumble-xpad-v2-1@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xbox One and Xbox Series controllers have a motor behind each trigger.
The rumble packet already has fields for them, but xpad always sets them
to 0, because FF_RUMBLE only has the two main motors.

Use the new FF_TRIGGER_RUMBLE effect for them. The packet sets all four
motors, while each effect only has two of them, so keep the last values
of the other two.

As with FF_RUMBLE, all devices of this type advertise the effect, because
xpad does not detect which motors they have.

Tested with an Xbox Series X|S controller (045e:0b12) on USB.

Claude (an AI assistant) wrote the code, the test programs and this
message. I reviewed them and tested the patch on my hardware.

Signed-off-by: Gabriel Aguiar <gabrielaguiar96@gmail.com>
---
Changes in v2:
- Rebased onto dtor-input/for-linus, which now scales the main motors to
  0-100, so the trigger levels are 0-100 too.
- Read the trigger magnitudes in the switch, like the main ones.
- Added the base commit and prerequisites for the build bots.

v1: https://lore.kernel.org/linux-input/20261226-ff-trigger-rumble-xpad-1@gmail.com/

This depends on "input: force feedback for trigger rumble motors" (v3),
which adds FF_TRIGGER_RUMBLE:
https://lore.kernel.org/linux-input/20260731054159.1982164-1-guillaume.casal.42@gmail.com/

 drivers/input/joystick/xpad.c | 44 ++++++++++++++++++++++++++---------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 06a68f7a9..a9a1213ce 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -1561,14 +1561,27 @@ static int xpad_play_effect(struct input_dev *dev, void *data, struct ff_effect
 {
 	struct usb_xpad *xpad = input_get_drvdata(dev);
 	struct xpad_output_packet *packet = &xpad->out_packets[XPAD_OUT_FF_IDX];
-	__u16 strong;
-	__u16 weak;
+	__u16 strong = 0;
+	__u16 weak = 0;
+	__u16 left_trigger = 0;
+	__u16 right_trigger = 0;
+
+	switch (effect->type) {
+	case FF_RUMBLE:
+		strong = effect->u.rumble.strong_magnitude;
+		weak = effect->u.rumble.weak_magnitude;
+		break;
 
-	if (effect->type != FF_RUMBLE)
-		return 0;
+	case FF_TRIGGER_RUMBLE:
+		if (xpad->xtype != XTYPE_XBOXONE)
+			return 0;
+		left_trigger = effect->u.trigger_rumble.left_magnitude;
+		right_trigger = effect->u.trigger_rumble.right_magnitude;
+		break;
 
-	strong = effect->u.rumble.strong_magnitude;
-	weak = effect->u.rumble.weak_magnitude;
+	default:
+		return 0;
+	}
 
 	guard(spinlock_irqsave)(&xpad->odata_lock);
 
@@ -1621,11 +1634,18 @@ static int xpad_play_effect(struct input_dev *dev, void *data, struct ff_effect
 		packet->data[3] = GIP_PL_LEN(9);
 		packet->data[4] = 0x00;
 		packet->data[5] = GIP_MOTOR_ALL;
-		packet->data[6] = 0x00; /* left trigger */
-		packet->data[7] = 0x00; /* right trigger */
-		/* GIP actuator levels range from 0 to 100 */
-		packet->data[8] = strong * 100 / U16_MAX;	/* left actuator */
-		packet->data[9] = weak * 100 / U16_MAX;		/* right actuator */
+		/*
+		 * The packet sets all motors, but an effect only has the main
+		 * ones or the triggers: keep the last values of the others.
+		 * GIP actuator levels range from 0 to 100.
+		 */
+		if (effect->type == FF_TRIGGER_RUMBLE) {
+			packet->data[6] = left_trigger * 100 / U16_MAX;
+			packet->data[7] = right_trigger * 100 / U16_MAX;
+		} else {
+			packet->data[8] = strong * 100 / U16_MAX; /* left actuator */
+			packet->data[9] = weak * 100 / U16_MAX; /* right actuator */
+		}
 		packet->data[10] = 0xFF; /* on period */
 		packet->data[11] = 0x00; /* off period */
 		packet->data[12] = 0xFF; /* repeat count */
@@ -1649,6 +1669,8 @@ static int xpad_init_ff(struct usb_xpad *xpad)
 		return 0;
 
 	input_set_capability(xpad->dev, EV_FF, FF_RUMBLE);
+	if (xpad->xtype == XTYPE_XBOXONE)
+		input_set_capability(xpad->dev, EV_FF, FF_TRIGGER_RUMBLE);
 
 	return input_ff_create_memless(xpad->dev, NULL, xpad_play_effect);
 }

base-commit: 66636b9305904d97a0bb8ef9bbee2a8619f80947
prerequisite-patch-id: 07121ab05803ed19df76e29050e876ad5622c3f5
prerequisite-patch-id: 6b0b7bd93395f01e6c62790385cad98fb0b13ee7
prerequisite-patch-id: 98fabcfeec5d980f9e9c65c03f0ce1850d6c79e8
prerequisite-patch-id: ab91a5397f4878c34bbeb6c00c64dc867cc88ff5
-- 
2.43.0

