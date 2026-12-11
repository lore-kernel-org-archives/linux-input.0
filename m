Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968743;
	b=weORFuz+sLbKM/22YIdZ2CXfocKukCTbAcow7Izuw3LjufICkUGI/tL3HnQ93byRwU5g
	 PGJi0+aOpcqEQjZVfcJwHVykUa38uRh0mxmGpaPTO8GNp+uGYQyRkB4B1oqMSlA1EKqFI
	 xvFlW/6GWjHY46CSzB1I6CpZVrgn0OejVig/k704f5g4wljzcT99T6Vi63jXTp4I7UsDC
	 tTgIijJqzp3BGLZYYRoufgLg5riM+9QawyZQ5d79VD02MosYFfxMvzqOspCVY/e4NTAoC
	 sHnTkB5bfgStEnSRuHQ8PfGqlTLjp/L4ui3nfZrPqKthod7I8EvTHv/zNE7QZp+hN/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
	b=Us83iYLEXzQ10c/paXCTLsKHaMaWN2avwhpEjRdhyIf7IYIEqjCK58Iz/U4N6sw8g3Hd
	 dxihnEJ51pM5JQtZjCF5AKeK42BLdzRvASbFrns7YLtntBxZKt8+eFxivuu5AHZ/oBIUG
	 rxwJeVK7v/nsgYXUfUAkSIwV93hn4xRMPDoZ88yYc6JQCy7YPLkLFkcf08vSQRkQxjV2d
	 4ucvYqNhpT8HZ7KN95lOQMZijs0UI5zGYrbruFZ/VSGobmbKMBFuYvOPuf9vWNyBIgJPZ
	 4EsYrT2NhgBU742ennk3eQQBE4+hvbSGSzai2dgqmq7Drf79Rxgxqs8dLYHVj4VPkfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pT0rRvo/";
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D50606A325
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 05:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D50606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pT0rRvo/
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f45440bab6so1130035ad.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 21:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968742; x=1797573542; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
        b=pT0rRvo/sKrc/z75OajxKOt9/V0EV5wNFqKUGvokZrc2TwDZZsaBrb3o+XU7seFYyg
         MU954Z56vzNt1dbGEJZr0SndoxnGy5aCLAss4+OnLYeoGYOUSrsZpR+nF1rHA1hVqWh7
         DMNwOWHLXNTdIcMUv5YP52L7oUKCSzvvipKQBgFP2jMnEk1VSvGjYf6p/C84b6MkYEWm
         tiVjgBvlNQI1jbCrGauE/BRXm1VwYYcGgCQm/wP++Kz+3FinHDH0loIXoPf84vGx3Sba
         jkC9kTKoz+ILXkJbr6qYPvc1zILT5M5cN5jZot0L/PDHndNmzuQs7ygMHIXeRiCFgPdz
         e3Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968742; x=1797573542;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
        b=SwBdw1POJpfFyDLNGyvtHilB6JpFI/P4oAYy0PPOKTmELcPYJXTxIyp3X+NXJ/U/Th
         jjdy02q1NSemZhhWsTNvi2kdiwCPIOT5Iu2gxfXuwD2blijKcHCITyS40VZFI+MIcCje
         5tj2rKcdLcJ6wm8PSsLu2gUkufjWwilf39qYTgBAPvX/S05oZruF3VkpNHX91A03JACc
         2N4tRpofiFXZB0jTr05iugz9oGOp1lP9XGZnrF0d2JrubvTIUfHMAW/mJYREOJ2/MVxP
         COqbYsLLDuJ6BFppRTg0QwrUmK5Xw0edtOsLbT8IZTdC3YCrk1eJYWH4a4/+HJG3kieQ
         G+7g==
X-Forwarded-Encrypted: i=1; AL+hErFp/6oXB57lTkGLWEeeVidfHw39JLKfNeQaf9vn4mKU4KXyrLb/RzlB4Fwe8mTaTbBcPZDgpEz3Jf121Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGk9D5lkRtpUv0z+MYsxX7TWsz89K/8ms1gDI+1D+yWHxjcmf8x
	0Y5Aw0tBfPnRCSknqpbKdmZzCNSI630U5k7Dhkdzs3jz2VI17WpaLMmN
X-Gm-Gg: AZFdTZfAqPvmaoPT0JaoIqF/OshxrHl28yk+K+Mv9wcCBSGgp5VGso0J/F4gq8ZIAY0
	mt/p+IN6FAJIzAjUh/C8K9xQR40qSZEYzYYqg9OGGbo+YgkMQvc0d7IbcTexgXJX2t2DGqBZHhJ
	IPVJDgKLLR4vXSqFvf//LUn+1XKaRqtZMfrD+uMIi6GyJmiyXVbKG1mcs9Zk0rjQe1Qgk9Zvddx
	aYa0wT6+Wfu1rvI4i3/9YEjjfIyDYOsATqhNhIfp0LHXv4HCEhRGJjWFluE4C5zoGbXQEraF8mU
	S2GE3xdQRZJGYQ3lrZZai80wQtwZC+rwPuCxTBosy3jz6uC0YOYwAZy2SQQ+zlJQ87JEcbHD/3y
	f8sV5mYqn+jxDlno6PrCA/kTG1cuK8/nOzyH59f2w4KZaz1Neyj1eQ7SvvACyfkEyr61BK1nKDK
	xuvEvhGARzOQ4upVa9Id4XKy71MFUvQFd5DCjWrH9B1JEmBkvQJeTEfw08vaTzwZ1I/IfcXfBsC
	KKWiOXCSvsyueH2UH4wQug5NX7VM0BHYAT43H7b2enZbh8nRhDmeA13ia31sUq3IQavYeRZBxdK
	ToVQNAaG0LLhAwNldEVl8kS/aJfaHF6j2ABjjTtMg2MNvs+IuyWjUEsbP5xnSlVkBRQxbThRXj/
	vQ1EnKwPcUfrpevtWCxeTDFlgKZh/TmLi9NS79D4//Z5G9PN27rpF63u99fqQP4Q=
X-Received: by 2002:a17:903:2442:b0:2f3:df56:bd90 with SMTP id d9443c01a7336-2f47bc4e620mr15767025ad.52.1796968742073;
        Thu, 10 Dec 2026 21:59:02 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a3413sm8673475ad.46.2026.12.10.21.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:59:01 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Subject: [PATCH v3 0/2] HID: picolcd: Fix output-request and framebuffer
 locking
Date: Fri, 11 Dec 2026 16:49:36 +1100
Message-Id: <20261211-hid-picolcd-locking-v3-0-c86b731a50df@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WMQQ7CMAwEv1L5jEXjAge+gjgkjmkMVVIlgJCq/
 r0JHDnOanYWKJJVCpy7BbK8tWiKFYZdBxxsHAXVVwbq6WTIGAzqcVZOE3ucEj80juhEDj3zkcg
 w1Oec5aafb/Vy/XF5ubvws6Wa4WwRdNlGDm2q0f1ftCqwrhvGZT1QogAAAA==
X-Change-ID: 20261211-hid-picolcd-locking-bee40cc5221c
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 =?utf-8?q?Bruno_Pr=C3=A9mont?= <bonbons@linux-vserver.org>, 
 Clark Williams <clrkwllms@kernel.org>, Helge Deller <deller@gmx.de>, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, 
 Patrik Jakobsson <patrik.r.jakobsson@gmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, simona@ffwll.ch, 
 syzbot+912222e4cb82423535fa@syzkaller.appspotmail.com, 
 Takashi Iwai <tiwai@suse.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Mika Westerberg <westeri@kernel.org>
X-Mailer: b4 0.16.0

Hi=20Jiri,=20Benjamin,

This=20series=20moves=20PicoLCD=20output=20requests=20out=20of=20spinlocked=
=20sections
and=20fixes=20a=20deadlock=20between=20the=20last=20framebuffer=20close=20a=
nd=20the
deferred=20update=20worker.

I=20rebased=20v3=20on=20hid/for-next.=20Commit=207e1b58bd6d36=20("HID:=20wi=
imote:
initialise=20rumble_worker=20once=20per=20device")=20already=20added=20repo=
rt_mutex
to=20struct=20picolcd_data,=20so=20I=20dropped=20that=20hunk=20from=20patch=
=201.=20Patch=202
has=20the=20same=20code=20as=20v2=20and=20now=20carries=20Helge's=20ack.

The=20driver=20builds=20with=20PREEMPT_RT=20on=20this=20base.=20The=20runti=
me=20results=20in
the=20commit=20messages=20are=20from=20the=20earlier=20baseline.

v2:
https://lore.kernel.org/linux-input/20261120-mail-picolcd-v2-resend-2026112=
0-v2-0-d7531fa8061b@gmail.com/

Thanks,
Aveline=20Noir

---
Aveline=20Noir=20(2):
=20=20=20=20=20=20HID:=20picolcd:=20Move=20output=20requests=20out=20of=20s=
pinlocked=20sections
=20=20=20=20=20=20HID:=20picolcd:=20Avoid=20framebuffer=20last-close=20dead=
lock

=20drivers/hid/hid-picolcd.h=20=20=20=20=20=20=20=20=20=20=20|=20=202=20++
=20drivers/hid/hid-picolcd_backlight.c=20|=20=207=20++---
=20drivers/hid/hid-picolcd_core.c=20=20=20=20=20=20|=2046=20+++++++++++++++=
++++-----------
=20drivers/hid/hid-picolcd_fb.c=20=20=20=20=20=20=20=20|=2056=20+++++++++++=
++++++++++++--------------
=20drivers/hid/hid-picolcd_lcd.c=20=20=20=20=20=20=20|=20=207=20++---
=20drivers/hid/hid-picolcd_leds.c=20=20=20=20=20=20|=2031=20+++++++++++----=
-----
=206=20files=20changed,=2091=20insertions(+),=2058=20deletions(-)

base-commit:=2047d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id:=2020261211-hid-picolcd-locking-bee40cc5221c

