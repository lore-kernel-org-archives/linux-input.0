Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796517508;
	b=j7Lup6oOu+O2l3q6fPOUhuXZo4eWipFndF0CwbVaU3IeyXD4nF+6QQRx9pL3+VwlG1yA
	 OrdcfmSRnaqoaASZKvgcmxK5Xxzhaf3pfPJY3rBBtqGW/xqTdKKG6sf+zXPp3sxIJPh02
	 Cj+3VWqhnSatE40fn2GDv+3d9sz4g7n7Ik3L1LlDx1yweQJadDiQ/K3JfIlFbeqX+0S0H
	 5T2/6OzO+h9aJf1y+ukr8ZNo5unWTKi/ohk6PU7kOCGEjJBAz18BvV69JGIx+1tsQhnuO
	 CSXYu+/gyI3fxhvswKf+EwE0lT+ugbq9bRRQCBokyGy1x+o/FfJWJaLq0dVetZP2LeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Umd209fFefu7j26U9ekmwAVbxwzep3GAJMJP393WZ+E=;
	b=CVBuF9ULdeO67P91twtzxEH6gqu9dV+Zr8WY/kdx3Q/ujn1vgOYJZ1P9yOxtuCq9UGnj
	 esHiD5w9BZtDcyMP+niBVkJmSFyInQ6bc3d+z3PhBnlmMnqgZiPaSGIaZuEHyt0LwCbfU
	 plJBwozNVgJ0hXiD1G67bmFNMxW/dCu6vUpAr2VjLyvvilohIujXFPNAM9HomHTK1Yc+p
	 vuYIDmjccsC5qULC1wdRmZ6K5qp0LYUEWrtMK0G2Qg4LRESm5P2SVlhFOQxVsRZMganSG
	 xLbo9WrERJGVhHIei3jW/olWmdNr9p7h+ZyCY9iIRybAosJ/HmO/yusCXR4UOvgNoMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oIMBoA8y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2044C606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 00:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2044C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oIMBoA8y
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso2846558a12.3
        for <linux-input@vger.kernel.org>; Sat, 05 Dec 2026 16:38:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796517506; cv=none;
        d=google.com; s=arc-20260327;
        b=fQveMXBIoMHqDO7T8ldKzDa4odg2k/a29JS5bhtYz2tZq3xv6iRIGqESppbKHx9nMN
         7LRDsqkDSO3eVwAtc+sfYGuCM9aycWu8G2GqB3t4/fKGEssPuFiYCKVZAM0GPhfdtYW8
         S6oBoaZ+05aS3mXSajUdtCD6Hchvhhd28CJHW/4dtFlova5H69tVb2QzYIovaDZDGFBb
         9dHmQ+XPNhewqyZwkSQWOqeoN2i1xQMjazyGGoCpZHeMr7TANvusLjQoyyf/B9UTwcpd
         yGWdxfv+Wo/RuYBWRoNyvtprWkFVnXgJ5Wu+vaLBaz8sYNbL6ekLF9gfkqRnOIpYv11Y
         JUYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Umd209fFefu7j26U9ekmwAVbxwzep3GAJMJP393WZ+E=;
        fh=QBRj4p4k3geAuvF2WSiVLGKXZmHqCuQAf/1wieg5t1c=;
        b=BJrV/FZgqjYScwEiKWv5XpqFbeg9zOGHkd9YWnrojbODz7VDmp61OwRNkq9QcQLHhp
         LKbItfEDGsPOvizEP4Um9RAwU1FQMNYeJxIJ1x6ej4ysokf23d4Iwqptg1auPm8VtHN2
         sA+Y9DhRVsYmkyhEuzIImar2DFuJ3HLvRYBQPVrQYMaW8bqEZNhrmRLOJ9sX35e50T9K
         GlXcOjCBDEcerd/xFV4XFGeIoMfZQndUPPprAypYo9swZws2Yv47BLa8w8tGtLdpYQXG
         yQYn9GyEyl9DQbO0S0h73F4+oUmyIPQ3OxCGmyze9Ciw5wwdlSF5hEgKyl0mgJXIfpVg
         IUbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517506; x=1797122306; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Umd209fFefu7j26U9ekmwAVbxwzep3GAJMJP393WZ+E=;
        b=oIMBoA8ybF/E0gYf1NPIm6kh7PeQi2hyxGso37ejzTVM1JfkMdd/r2ZpluOJ+MDNpq
         krJyS+bjEmZoqwqeICgzpPGLF4aJYLWpzTU5tyoxBOyuWqZkf9l0D6CeedHliUY8AI4w
         Nq3F1zcrI92h81fl6T3krtx81R/o8awHl+flQhIX14/JE/WFJpVHmDmkIS7McOG+k7Ol
         RFscfI1ROO2KU/IpP4hkbt59rRg0dxqJEY4k4q8BvSBB9IGsk1nAz+S/WTgRaqegT6eu
         vjmMHbxiUZd3/sNobISto30L5FWWtjRmNhG7V8nTIf0/o1g/cDVyRnXlhI93AQWMeE/K
         GzOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517506; x=1797122306;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Umd209fFefu7j26U9ekmwAVbxwzep3GAJMJP393WZ+E=;
        b=YiyBKz0pNzewAH1mckKwMtwXGFCITvC4Ae3DvpgH8BsYMRqZQKCVD6+vsZM+oXK8Ow
         cl+OGLYr6mYezkcZcmXfP7aXuSDJxh9uRTMvnW2VAWq/HKtRG1iiePMGpp+BxWrmWGBC
         1F/70zZqfBcGD2t0CNSNoa0gKP82EVTq3ByDjib6iXiiNkTKQxO71kdbq0kXUC4nsLPs
         ccXz4Pz8CnBTSOQTXe672Q1ySeP8FV9F423YED5aBl5GcMpBa5cEYffEfv32iXoKJsS9
         slTeBXBusDQyK/GbGug9iD3K4NFFCHE/XqVpOTKrjuuQeJyOtEcFsX3olKOTS6abGSA5
         u/2w==
X-Gm-Message-State: AB4q+uGD5ifrjVRX10tKznsd2abXWd9bM384cYvPuPu/u36cr6T7L9j8
	y8Lm5j0Y3sPfz6yhJXSvCYe/xHc7CGKEe0Bvc2DqwdyadXKDWMhAPEsX5VfuBqFxNbVnCSbsBLS
	BQGh3rGODNxRIcZAsXWhvaBj/GPtWDgn+h38i
X-Gm-Gg: AZFdTZfuKtGn4tgKQfzOkuYQjJ5q9pfYykDL47Q7PaGM/Dj49qLHUnnt8NCSmLo6QD4
	WDXUiaCB+J8ZT7ef72kwGqpI2JWi09j8DCbETc6UjAHcRkILohGCRr4OxqIFVcAvfodJaG65H8Y
	tUIkaSGDdiUlUtmANt00MCWK7Xw9hat+WwmtLXnBNao4tMnAeuyhbVxgke9HDnVPV1Emc498fua
	TQHTUFkiVVB53+MfQgxwF15+qDddcZxtzO4IQnuGhqU2/rMLjxN8cOsQbjKPKvzVuY8FmFmhPwG
	a9iEt5xSoC077wRQGFUAUbColSnVwaHiDpjD1W2sC++KSRD/2pAAdkemxqn7CG+U+DaurPkENbg
	V2Cv8KZ/ChpX7CeYYOQCS+L0dROGZKLbckl7FxBN/jFNh2v/LzSKUxBDIJ9K3zLaeLw1ZIebBxn
	NvjB2V8+HYvR+qz/H1L0cK
X-Received: by 2002:a05:6402:274b:b0:6b6:edfb:5885 with SMTP id
 4fb4d7f45d1cf-6bcc04e391fmr3377137a12.1.1796517506422; Sat, 05 Dec 2026
 16:38:26 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: DAEZ CR <duvicr2007@gmail.com>
Date: Sat, 5 Dec 2026 18:38:15 -0600
X-Gm-Features: Aa3M54rizPIitlXkYWC6Z5DozFbqiGHR0M0nMplkfJkgWwViEq0EsETzO4vmKYw
Message-ID: <CADAttj+xE_Nqb+x3=_xibZ_ahLQbSLz88J3QhMs6HnqN6wLr2g@mail.gmail.com>
Subject: Input: xpad - GameSir Nova 2 Lite 2.4G dongle (3537:1098) resets
 right after xpad binds
To: linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am seeing a reset loop with the GameSir Nova 2 Lite 2.4G dongle on
Linux 7.3.6 and would like to ask whether xpad could avoid it.

Summary
With the GameSir Nova 2 Lite and its 2.4G dongle on Linux, the
controller never ends up as a working Xbox pad:

- By default the dongle first tries 045e:028e, the kernel fails to
read its configuration (-19), and the pad falls back to 054c:09cc
(DualShock 4, hid-playstation). It works, but only as a DualShock.
- If the first failure is avoided (usbcore.quirks=045e:028e:g), the
dongle reaches 3537:1098 ("2.4G XBOX 360 For Windows") and xpad binds
("Generic X-Box pad"). About 80 ms later the dongle disconnects and
the whole sequence repeats every ~3 s. The pad never becomes usable.
- With xpad blacklisted, the dongle stays connected as 3537:1098 and
does not reset. So the reset is triggered by xpad's traffic to the
dongle right after binding.
- Wired (USB-C, 3537:100f) works fine with xpad.
- On Windows the same dongle works as 3537:1098 (Xbox 360 controller).

Hardware / firmware
- Controller: GameSir Nova 2 Lite, firmware V8901. Dongle firmware
V3100 (both updated with GameSir Connect on Windows).
- LED green (PC/Xbox mode) the whole time.

Software
- Kernel 7.3.6-11-omarchy (Arch-based; the same behaviour on 7.2.15-4-omarchy).
- Driver: in-tree xpad (it binds by vendor/class match; there is no
specific entry for 3537:1098).

Logs (dongle, default, no workaround)

usb 1-2: New USB device found, idVendor=3537, idProduct=2106 (dongle,
no controller)
usb 1-2: New USB device found, idVendor=045e, idProduct=028e, bcdDevice= 1.10
usb 1-2: unable to read config index 0 descriptor/start: -19
usb 1-2: New USB device found, idVendor=054c, idProduct=09cc
playstation 0003:054C:09CC.0011: Registered DualShock4 controller


Logs (with echo "045e:028e:g" > /sys/module/usbcore/parameters/quirks)

usb 5-1.1: New USB device found, idVendor=045e, idProduct=028e
usb 5-1.1: unable to read config index 0 descriptor/start: -32
usb 5-1.1: New USB device found, idVendor=3537, idProduct=1098
input: Generic X-Box pad as /devices/.../usb5/5-1/5-1.1/5-1.1:1.0/input/input280
usb 5-1.1: USB disconnect, device number 69 <-- ~80 ms after the input
device is registered
(loop repeats every ~3 s)

Timing of a few cycles: connect at 17:49:25.572, Generic X-Box pad at
25.752, disconnect at 25.827; next at 28.231 and so on.

What I tried
usbcore.old_scheme_first=1 (no change), another USB port and another
host controller, a USB 2.0 hub (no change), usbcore.quirks=045e:028e:g
(reaches 1098, then the reset loop), blacklisting xpad (dongle stable,
but no gamepad device).

Questions
1. Is there something in xpad's probe/init for Xbox 360 class devices
(LED/rumble/init packets) that this dongle does not tolerate? Would a
per-device flag to skip the initial output packets be acceptable?
2. Is 3537:1098 expected to get its own entry in xpad_device[]?

Happy to test patches. Thanks.

The same report is also public at
https://github.com/Magniswerfer/padsquire/issues/13

Regards,
Duvan
