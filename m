Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371589;
	b=BNLYbOP6nKU2DZMzz/PoSgz2cJkafbSlEjm4EFWKUPSR4fyGwBdvr3Odgny0JAtaydXO
	 ACpFanXScnSGCKqEgdWtM9FXaNmmF+Pqip3Y1nd60EXL3WW6CYfVfs8TyeBDsqXzKyKTu
	 az1FoGfgh20FKsnnJjqw+KpB4KQrAD2ZlzRXV0KTEWoDxasu9hTUVwQ3d3tJJ79TWNu0w
	 1pNUmuVEeELiV0RZcTEq0uua1lIHYgelkZ0zFEmM+pHgC93tA9H4wT1jwLRQfAOnQvnZe
	 ACBo5vCD1xLPPvS5Kx1A7ZHq91/fptIrT8KdjY26so7t+D0M3/2BHtpP+eMN0bwswCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371589;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z0ElCgY3rxommoDWSOpU09TXZIN5wxhup1PGp1/a63U=;
	b=35NYHmqBn+v/oXiQuoxAyMldbEqAvqLU9p2Kbhl4IgfTB9JT5kBruzKgGjzCf37YllAP
	 ABhFavIgqMXUVCucEjuq6bMjc9OIXnSowXQyeCYkeKDdJLP4DPUERKN4JNkhf9lHowIyD
	 OckNV7thZOw2NT0PZxBmPz+uPFfdxPrUyEAHZwNoOO3EUptv5bUqTeaK9OLVejhRLyxPp
	 fxB0MCSkTdshzA5oFkh0CAUezcsuZybf/8tX0BXycSV5jCyU4yWGfE+ImZddx+q4ga832
	 kFd5434A56hRY4jO2nia+jc3ySOuRUjAXacqF/q/t0tqcy68W4mZq73v6zmzBulOs/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=mYDmz2D3;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086F3606A322
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 08:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 086F3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=mYDmz2D3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796371584; bh=Z0ElCgY3rxommoDWSOpU09TXZIN5wxhup1PGp1/a63U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mYDmz2D3sujcJ7Dbv/u4fPJDJqibVbA5AqcXNzJIROFhe9QjnDFyW9JBi3cnA+LgF
	 moO5EILyWAq20h/R7cCErwIYmmtFXIcmbgmaUEKzVQipNksnq3bZU5ks+WxfXzjJMw
	 5lf5eKWgwBpA086ZsibHPX4558QPnsuOI2R/PX4I=
Received: from 1.0.0.127.in-addr.arpa ([113.70.96.231])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 19689462; Fri, 04 Dec 2026 16:06:22 +0800
X-QQ-mid: xmsmtpt1796371582tyu7hi853
Message-ID: <tencent_3A2B31024DB51E413C6F87F331098FFBD207@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeKAXzw3S4/wiwrFspPky+lErIXt1bdSD/tY8iV4XIK2QeP+OXgC
	 MyC+BNAzYbo9Fnhx0tptADeGmRxQc+hmxkp68PiTzqQh+x7wUy8AmT45PXe7cKMLx/bT+Ut5EzLJ
	 ocow3lkWOOdkbW5pPTLfizoRYRM+dJaBeOa786CJ+G46enKghkgd5Nzzen5724ibJguASK4F+i22
	 mZmx9d6XZl3xk4NMR6NFKUOY0FAk0rSgwzJ0rHGx8k7WtyqGpeNZCNPJSvhBFl62N8NfqVnHVHpw
	 gyw/V0mcegpA4oUPkC5mSVsEWCiVkC56ZRmZuyW02Segi9jbeGHa5Y4UTBZrP2qIl4LHQj6BFYti
	 DGMIheHuoCmxOxka4NANHGkukPEz8CZpzHrrc7OAy8oQtG9vrM/NiVkjlUmr9kWBkNVDVU5Qi0bc
	 +boDkOC+bQ8Xj9LIG9J16kW/6CSxzzx3V0yiT1mM0Xi7zmBSaVybx/UbKwX6It7RoKCQfRlLHpYv
	 8ZUVO9YuoBXubRPbHHS4qzpvG7Js/HR5jRlkd4kKkTpEaFtPTenvj5299Eb+kvvsf5T8aXPTh2LD
	 P307iLEf+G5kJS5+9nIVlnmqlV4NL3wzqIwb24DenRpCJ9ohQv4kKPX6i9NRwi2oHMcfQpygVFUd
	 /4I5K64YywYX8CGHXciAeoY6nn4a4Ire3Yr/FgFZjiKEpS5rhPmT7brkipzuotC2vrCyPbAIcCEl
	 5d5YPtf+kZzPhZ3NiCqfD1aG0YKH68YTbiwffXxBmjGZhNipmHN7loyb6xIZe/J1ovmjRJnAcHcz
	 RJma5NR+vDL7T4WWQfDAHEGw2HqIaJi/WOeejWkkdepBD1/kNh1yBz74jATC3hXaFfRPTm7ZGMwe
	 2xgzcJvWcCa4gNEe/U0ECqM+u/GRFn3B+gAmQL/QeK6UbWN5sRqE205FAh0HVPJjp9M7y4+R2zsL
	 0DOdQVIsHqe6IEsgJA0rRd/efiAjrMX6e9+8XP5rv6T3yvPKYEwrNjawzVYK65ahQVKeUtq7Tavu
	 Vq/eurBTILq5F4zPXClcxuFowmRAffNsmMuFbunY5nw2iZVYofB0qxz9pRsDI=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: sthho law <17236081@qq.com>
To: linux-input@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>, Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: Re: [PATCH v8 0/5] Input: support for STM FTS5
Date: Fri, 04 Dec 2026 16:04:52 +0800
X-OQ-MSGID: <179637149245.34202.4807305593420346909@17236081.qq.com>
In-Reply-To: <20260925-stmfts5-v8-0-0fcf49e2c85f@ixit.cz>
References: <20260925-stmfts5-v8-0-0fcf49e2c85f@ixit.cz>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi David,

I have been bringing a Meizu 16X (SDM670) up on mainline and its panel
uses an ST FingerTip controller running FTM5 firmware: chip ID 0x3936,
read through the 0xFA hardware register window at 0x20000000; the CRC
register 0x20000078 reads 0x000002c0, so the 0x03 error mask is clear.
The FTM4 probe in
stmfts.c fails on it with -ETIMEDOUT after about 1.0 s, which is exactly
what your series addresses.

I have not been able to test your series yet, so what follows is only what
I verified from userspace on the raw I2C bus, because the GENI controller
of this board returns zeros for register reads and the panel had to be
moved to i2c-gpio.  All of it is consistent with your FTS5 ops:

- After a soft reset (register 0x20000024 = 0x81) the controller reports
  event 0x03, controller ready, on 0x86.  Its firmware runs from flash, so
  no download step was needed.
- Scan mode "0xA0 0x00 0x01" (active, multi-touch) works, and with it the
  panel reports 8 byte records: 0x13 enter, 0x23 motion, 0x33 leave, with
  x = ((ev[3] & 0x0f) << 8) | ev[2], y = (ev[4] << 4) | (ev[3] >> 4),
  touch id = (ev[1] & 0xf0) >> 4, and ev[7] & 0x1f as the number of records
  still pending in the FIFO.
- On a 1080x2160 panel the coordinates run up to 1079 and 2159.
- The interrupt line stays low while the FIFO is not empty, so the drain
  has to happen in the threaded handler; after s2idle resume the same
  initialisation sequence is needed, as your series does.

If another test platform is useful, I can run v8 on this device and report
back.  It is a plain I2C bus, level-low interrupt, avdd and vdd supplies,
1080x2160 panel, and I can iterate quickly.

Regards,
sthho law

