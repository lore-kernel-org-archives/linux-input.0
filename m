Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326791;
	b=kPwfOplmvxOf3iKyVqY6K/G9FcM8e7ex5QaQyZK1QpZQpWASItjBKhlUcJBVgmfCTR68
	 LhI5k3hJeqb4G83SnT9Jm6hWc8Lr2MHoIV54idl5accNWWUiA5GZqA+xU4Rh7a/YzeIjj
	 Z+9lDh+19f6BEzT7RknZ5+7P2jxpJWuD+7iWpLWgwUms0ZooyboRa1Xp9FDqrNZxl4PW/
	 lK4woKTy2LFFO8YDAqJC26buDuRY9ZxP4cnNKXwEwgxdUyMtXaRNKqkfOSc5B4UJw+DHw
	 ALT2OVRBLWPd7pQwG5kCpdtxlQUrkifOZEd/q0AeSXkyvz3ZdcE7iWklkWBJA7dJ35g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=meZA407NYU0PFoNwzOOK9SLarZ3EgamEecwFm6wX3A8=;
	b=PKrfQqKpp4eE7qtyml8WX8D+CqdP1DdSagYydyhpsR7tp/TJ8J0IFfW72GyEytamc8rH
	 ILh7pyWi8U8/XrybBtezh2xykKERz2vLDMX9a6secdTg/PSH2DMTocUjIpzJk6Y+c5MH1
	 RC8uz0hGSylx/EeJOnw2752y55jtoAQr3Rz4wL+jKyBey9f8DURROeeLTtTWc64y//DZS
	 rAr0tldUaW3vf8DH7cC3lD+nDW5jdGLvvsT9T0SPqjIJtuUNmPpBgDebuKdwfmRVbS3J+
	 mylXoXBtszsHuNXfWVrcCs7S4ooiof6sR7eiup320ND02GsLVSDH4svSNBHtcvKGZew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w0otld8t;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B581F606A331
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B581F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w0otld8t
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so3111524eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326790; x=1798931590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=meZA407NYU0PFoNwzOOK9SLarZ3EgamEecwFm6wX3A8=;
        b=w0otld8tf36T9KGGC0xy/BfYF3EHjlWGEwmAHVZ6UiT/U65pAVygqRmgwXsIaaySpo
         plL2OFc8gLjGc7bJkBPc2Q/4Du7mEVz7sL1N6zpqebPsPYIvJN+8OalT04Iuug/BuQAF
         wZclIjZMAkGI87eAXVkWhNZwIkMj4wNpgfFdmQycHKsPJJKA1Kjco2KM7X9AEL6T5opb
         VW8EuG+I1F6hDTRitATOp/Jt3G/j14nc/HAs25t+4u63BfD8kc+JCwtYd242fYo9SIm7
         IuXJKpuKKeNvbWDLS+2Eze2TBmZqinVL3654FZFyMj3MMpqg6rOCOmexzgwNqgxnk0P9
         OqcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326790; x=1798931590;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meZA407NYU0PFoNwzOOK9SLarZ3EgamEecwFm6wX3A8=;
        b=wF4KC8dWlJEtqTp7qQrx93OOUtrptR+/JN4/Q7I1BhltcpB+QEj22phi0WoUXfea9y
         FAFKvyBqiOly6xv9+MH37uCRzbOEQNqTePJty13Ewyazw+e7QpT1dVyWqHurmNT6QsCS
         AmE6QM/kJ58a+/LBbMjMLmkWiyIlDaLrfD9rEK0UlKD6XiffKIBzI9HueMlP1LyppzI6
         i7Qy4f9x4otNfqe91yrDtey7iy4RPx1oiCtgoMq2x3vmSwT/ZqIOft7l0SKip5INYC4r
         BstXF0tjmwDC4mXLIibkDIo1uzIcuqUBjIamtu+kISsMTPA89QlcXBNLkw+Oos6CDl4S
         8Vcg==
X-Forwarded-Encrypted: i=1; AL+hErHxiBsEjPYBvORzrp/OEHP5iPulSoWPSOQru4rzLX5zruEFcfFdtmo5zkF13VS54BxbH+mRB23oc8+LGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFeawg/ZZHBgVJqHc5kSZCWAm4pUA6htzZ8KtjRVMH0PxwulSln
	00pP+oz5pxTy6OJFPFqBx3CPsA86J3tNl8WvNsFflZiOtFvmQoyYqQQ3
X-Gm-Gg: AZFdTZfWTBf8+Wm2sFcDvvYsjvHX6OLysnQyVZXq+Qc+ixDo8BlSC3akJLegiUB6T27
	zfutGGJyltaIhtc61w6e10jlfi/LRYcnOzgdTyrNQsz34K5EmJSKRRFw1LqvFb+czCglfqzylQu
	euoTAslVn4DryPTvVCsBbNRZPKWxVXgFS39BAdg7SKxtONK8Q3uyi7iK6ltAy1wNi/vQxs381V3
	n9ROtH3QH7LHYdlw8iS86f7HCsxOqCy3GRF3eRs1YlejqNbJqrqRxVdp5jVOBI+t5uke6RaKBpq
	KjWQcKiJSDJpt/TAHufExqhFpo1QWmmNtLPPoBoFG05TzyE1biJ6YARkiXAcBXTeJXF6Lcyrezx
	XXB7ltT9Ys6GIzKtO/kmf1YPU+L6YAheWy1W5/tCvhj5eBoXnYN1q6Z3R1ZYpfmGpZn87jnjx2n
	NsvsBBoWNpSLc42Nk3jXR9p7QE7tO6rVeOQeuqfa2H4g/LvaMby0x2B0YyiCW4zmzURquuhnUrP
	uUddC8KlAzb9ginJPcZ/ZtGIIi6W74tGwmeoY4OswN7J0NybsZbjyowQ+NF4VA08dNJCjjzICNv
	OU9yjkQD0fe1nch5iTgXjpMEs9E2imGsZtpB+XxU+Y5ZxVx120ck+D8SI+lckqcWjziPKh5YoaC
	R0E63hHmy1aJFSuM3nJlMbee80RK3tVB9hKqKvro3SfIl5mM/J18MKOLCjySJcAwgABYCNH3/7L
	7QgJRM6UDrByxJ/hZeF2Y9CEAE2mg5ODLlIzymZOh0mNE8lj4DKAU90qpGbW/SAjDcNTNUzS4e9
	MjBs+5M/zbkGbMfdIezMQ==
X-Received: by 2002:a05:7300:8c2c:b0:376:a6d7:8f6f with SMTP id 5a478bee46e88-38b182d3a6dmr24043148eec.17.1798326789834;
        Sat, 26 Dec 2026 15:13:09 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (200-149-63-10.user3p.vtal.net.br. [200.149.63.10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm37063651eec.23.2026.12.26.15.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:13:09 -0800 (PST)
From: Gabriel Aguiar <gabrielaguiar96@gmail.com>
To: Guillaume Casal <guillaume.casal.42@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 20:13:04 -0300
Subject: [PATCH] Input: xpad - support the trigger motors of Xbox One controllers
Message-ID: <20261226-ff-trigger-rumble-xpad-1@gmail.com>
In-Reply-To: <20261226-ff-trigger-rumble-xpad-0@gmail.com>
References: <20260731054159.1982164-1-guillaume.casal.42@gmail.com> <20261226-ff-trigger-rumble-xpad-0@gmail.com>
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
The rumble packet already has a value for them, but xpad always sets it
to 0, because FF_RUMBLE only has the two main motors.

Use the new FF_TRIGGER_RUMBLE effect for them. The packet sets all four
motors, while each effect only has two of them, so keep the last values
of the other two.

As with FF_RUMBLE, all devices of this type advertise the effect, because
xpad doesn't detect which motors they have. The values are scaled like
those of the main motors.

Tested with an Xbox Series X|S controller (045e:0b12) on USB.

Claude (an AI assistant) wrote the code, the test programs and this
message. I reviewed them and tested the patch on my hardware.

Link: https://lore.kernel.org/linux-input/20260731054159.1982164-1-guillaume.casal.42@gmail.com/
Signed-off-by: Gabriel Aguiar <gabrielaguiar96@gmail.com>
---
Depends on "input: force feedback for trigger rumble motors" (v3):
https://lore.kernel.org/linux-input/20260731054159.1982164-1-guillaume.casal.42@gmail.com/

 drivers/input/joystick/xpad.c | 38 ++++++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b522..78494a3e4 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -1550,14 +1550,23 @@ static int xpad_play_effect(struct input_dev *dev, void *data, struct ff_effect
 {
 	struct usb_xpad *xpad = input_get_drvdata(dev);
 	struct xpad_output_packet *packet = &xpad->out_packets[XPAD_OUT_FF_IDX];
-	__u16 strong;
-	__u16 weak;
+	__u16 strong = 0;
+	__u16 weak = 0;
 
-	if (effect->type != FF_RUMBLE)
-		return 0;
+	switch (effect->type) {
+	case FF_RUMBLE:
+		strong = effect->u.rumble.strong_magnitude;
+		weak = effect->u.rumble.weak_magnitude;
+		break;
 
-	strong = effect->u.rumble.strong_magnitude;
-	weak = effect->u.rumble.weak_magnitude;
+	case FF_TRIGGER_RUMBLE:
+		if (xpad->xtype != XTYPE_XBOXONE)
+			return 0;
+		break;
+
+	default:
+		return 0;
+	}
 
 	guard(spinlock_irqsave)(&xpad->odata_lock);
 
@@ -1610,10 +1619,17 @@ static int xpad_play_effect(struct input_dev *dev, void *data, struct ff_effect
 		packet->data[3] = GIP_PL_LEN(9);
 		packet->data[4] = 0x00;
 		packet->data[5] = GIP_MOTOR_ALL;
-		packet->data[6] = 0x00; /* left trigger */
-		packet->data[7] = 0x00; /* right trigger */
-		packet->data[8] = strong / 512;	/* left actuator */
-		packet->data[9] = weak / 512;	/* right actuator */
+		/*
+		 * The packet sets all motors, but an effect only has the main
+		 * ones or the triggers: keep the last values of the others.
+		 */
+		if (effect->type == FF_TRIGGER_RUMBLE) {
+			packet->data[6] = effect->u.trigger_rumble.left_magnitude / 512;
+			packet->data[7] = effect->u.trigger_rumble.right_magnitude / 512;
+		} else {
+			packet->data[8] = strong / 512;	/* left actuator */
+			packet->data[9] = weak / 512;	/* right actuator */
+		}
 		packet->data[10] = 0xFF; /* on period */
 		packet->data[11] = 0x00; /* off period */
 		packet->data[12] = 0xFF; /* repeat count */
@@ -1637,6 +1653,8 @@ static int xpad_init_ff(struct usb_xpad *xpad)
 		return 0;
 
 	input_set_capability(xpad->dev, EV_FF, FF_RUMBLE);
+	if (xpad->xtype == XTYPE_XBOXONE)
+		input_set_capability(xpad->dev, EV_FF, FF_TRIGGER_RUMBLE);
 
 	return input_ff_create_memless(xpad->dev, NULL, xpad_play_effect);
 }
