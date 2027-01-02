Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913538;
	b=L5q0FabF2+PLjShzW3EoyKb9+2FJVtGOTRpqWd43ucmSCmXpOfpHP24jdSKPhMNz7euj
	 wJ0C73B5YCTMnYB206fNOiPwWbfZgTDfUDHWFAtm8CBBKIflTpJkcDwuHgaQWFkveyY4o
	 0OPxv+B3kOhMK6JtMV37yk54dO1nHw7yT1+f8wjvPBe9KK9X62vhglzUwlw6P1pH7V5/r
	 ZWzOPjXoSgEBSQxPaYtENJAqurt8iPxbS32kg68Aef11NAPC3rOgY23tAewkFJ8BHS5hk
	 Pl8CkMHJK5iWlHn4p0raHRXmxScLYXmV6OwM5qWLlWUXYc4m/cg14UhrCOTTI9LnAew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/oJ7CZFW2fQGhN6YIS+4i6GUG2fCcUm/MLbck6oEfT8=;
	b=lu7+YJRIahgAIq//0XO8cHH9aqdTqVaN0fW4ftHLHNiz7QvI+2dD9KlzafPIKXQ/Is6M
	 xj8tbCjvmZpu1Mc33aAWvEMK32Eo6QENKfyjgRkkq/2GtMCH370Q15kO00isKMyc6cLki
	 wPOg2aXn718+4AVEi/cOECWukaZF/PK/LrlFqR8DXJtXu2o0f1XrrmWZDuZQyX4UwSqZQ
	 8+HLcGiS8W+OXlFxW0G7E4dIFcSVoAymXqrTEYFi+iUXu7FcjzI46y03AN9VNXW9vOsMM
	 QhAAhjV97QZ593fjVhl6ElEWPhFKIV957nV1iYISUmYs2X0/rmwHpUaprtuKdfTLv4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsgoICRR;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F3B606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 18:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsgoICRR
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf55591906so1752485e9.1
        for <linux-input@vger.kernel.org>; Sat, 02 Jan 2027 10:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913536; x=1799518336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/oJ7CZFW2fQGhN6YIS+4i6GUG2fCcUm/MLbck6oEfT8=;
        b=hsgoICRRput7L2ULE82jTMIK9DXAzxzAybWJ/G9s1xZO+g5t3Jw8aHTTmIpIPiqteP
         1o4Sl0hAQuA9QRmaMPvoodWDtUcC2hg/zxAIBbYfbE64kGs9Q7JwqGvlWZkr3VpvDs60
         dL/WwzYxCzOEoBUffICDhmioOWuDRzOVGZ1M1MQ0PN3vZr/PCo5K5ED2ytxV07l2tns1
         aiQtwVb/DDn754PGQPj/ALg6Yh0U4UIa3tkyq2D+T0tDGeWVJc3VXjOeVIvVaxXsYN0U
         rB+1uXThuK8JXTVqah/nTZy8UC7BqyetNQXJ+nMKH7gC1QHhxJeyR5tAPWThr8t2n3ij
         O0tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913536; x=1799518336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/oJ7CZFW2fQGhN6YIS+4i6GUG2fCcUm/MLbck6oEfT8=;
        b=tdSPIbIwd4bcdu7vplCqZTuSHrG37h1g3teHVCwDRfwWTcUoX+vK2Kg6ulP2K2tVt1
         kitgD5rVduvPDxYSMJow6Tyz5xQzDRIXns9LGBdJWCeRlnpRy8vjfFe2WsJiiOMCUDj9
         69HO6MaQnJTTugp3Iy53uSIuoRPGCbXxpMxfZH66Q/BicLIN+AqhwjH27RgFscf06TmL
         94zZviK2mCH1qV/dimrnU73XhBiReWeebyyrP9Pr6mRaWmSY3TUfAZATWFKcok6p1K7H
         rSw3q26nx+OpVgAi6UivkmlIDgg/wf8Dk0/o2e9DZeGyRRLs/xCpfkuxt6mL3M2n9kKG
         Hy+Q==
X-Forwarded-Encrypted: i=1; AL+hErEW5OM6qm4AWMtKNcBHzoYCRW4JlOTbWfDoCuDSvZeJyhZXd/FPI2DGHRztNI5407BQkeyPDa4k/lVoFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEDTQwQilFqKWCGpxzUf93JEIZoa+/EcgveDEIUDG0qPJDhBynl
	DyZoJntDN5URpwOH2yPpXSPrDUyThRhXdC+HdaMGp+rJ8Fq7HtOpKW3G
X-Gm-Gg: AZFdTZd01Jhc8qRO4ojT7lZmfkGrLsLKHsHMHWi9OYvNq4ybFBAtwxGsPPHOerj8kbY
	aEfgqB+XiRy4JKb0scfKv1yAN94mSTUIHCkoAb2TIy+8TLzuVbaErix6e0PkvbGeNgRIJ4pOg9O
	K6rMlS/eBov4TbhxI79NtyMj8RYWK1en1W4cEzanGpd7pma4oegQEZm61Nz8bJO2O0o1lfcreqE
	gwa8rO5M/IXEU4a4ojSIZdhjX1OfpgcgjpvBO8s/7TmptncF0cEEVQ/DO/OviQu5Ysg9AfYrcyA
	dJ9fDOAXaUJcVgeHJP48f4IblTFpzdmJElSYWgIMaOGTUBA5J1jRlJcGUPi1gE3w5PuR8OissMW
	ppGhjop9g27A1T/vEoLFQdsvCuzg7nE0sE0N+qZB7IZ/Cu4MEngFrJDQ5XYMWgFUdGv5Lm7Kj8W
	/UkT468MI5JGeIfMQBBK8JzvD9bNhNF8zwchZsXCBLmX4A4uaoqK9ILrStB7aPUkIfHrvA82kSR
	8wxr1HkonougPbuVRcJjxMesQiF0c2F03DRS2XH3LqvnXGbFGvJ/tdz1iCHZJjPUiUeTbhMihsv
	8CrCzlehSUYfHDbBQ0U8PnEZgOD8bbFh0/8tW1g2RJCuAe1NhtMqOx/Uy4Ch0X22cYuM2uRlZ7t
	4Z8SF4FA+kR4awxqGzDXBUPXwk1d54Ng69OwyoD8OTAZOsqdUR2ntDLh+XSfA0g==
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdcf8916bfmr544823265e9.5.1798913536129;
        Sat, 02 Jan 2027 10:12:16 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm82632190f8f.37.2027.01.02.10.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:12:15 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: Tomas Leypold <tomas@leypold.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] usbhid: logitech bolt (046d:c548) spuriously wakes system from suspend
Date: Sat,  2 Jan 2027 19:12:12 +0100
Message-ID: <20270102181212.396098-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102000029.311512-1-koslenart@gmail.com>
References: <20270102000029.311512-1-koslenart@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

I now know why it only fails sometimes: it depends on how fast the
keyboard answers.

I recorded three more suspends with usbmon, all with Num Lock on and
without touching the keyboard or the mouse. Times are in seconds after
the kernel sends the LED off report:

  receiver port suspended   keyboard's answer   result
  0.555                     1.644               aborted just before S3
  0.597                     0.545               slept until I woke it
  0.549                     0.997               aborted, xhci_hcd -16

So the LED off report was sent before the receiver was suspended every
time. When the answer came before the port was suspended, the laptop
slept. When it came after, the suspend was aborted. It is only three
suspends, but they all fit.

A correction to my last mail: I wrote that the answer comes after 0.5
to 1 s. I have since timed 80 LED changes with the system awake, and it
was usually about 0.8 s, but anywhere from 0.14 to 1.33 s. The slowest
one in the suspends above took 1.64 s.

In my last mail I asked if the LEDs could be left alone on devices that
can wake the system. I no longer think that is a good idea, because it
changes behaviour instead of fixing the bug. The LEDs should still go
off, but early enough for the answer to arrive before the device is
suspended. Here that means waiting up to about 2 s when an LED is on, or
less if the wait ends as soon as the answer arrives.

I can send a patch if something like this would be accepted. Where should
the code for it be: in the input core, in usbhid, or in a HID driver for
this receiver? The LED report goes to interface 0, but the answer comes
on interface 2.

As before, I used an AI assistant (Claude) for the debugging and to help
write this mail.

Lenart
