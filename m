Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864450;
	b=zav4+FmTc60ZI0uH2ohhtox+r8k7Bo7skyYpg10XoaaBTmtSM12HOGcG6w5lmoVbmNaw
	 OGmyWfywNIdKWkKCiynBYeGFt7u7EWG6rKcyt35063mvzcwtkdOCSGAhx3xFJE7KnNkgy
	 x552j8igeRONgaxr2bzGp6/zShPi2suKY5gE4og+hsLZ+IL6vvLxWqQR0NceNTCpK1l5U
	 NjvNW2K9ctb7er8MR5hkfuPoBZrpin/k8fY67JfjL4lVmSF1FpE2g7Li4vYDV7BiYvj94
	 AQCddV7CMC5WHv9tJQPgv4MyfaQau5Y6phD3lL3NDZBs2As7FQq5V/k7Ybpa/6ttxMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864450;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=oE6WxhcZ4D06+DaBNVTIee8xrNija/M99ESzRpYoy+Q=;
	b=2J++Uub9hAqpIimE6rNwAOTCYR1o4WNMlkXb6bp2yIglhjWOvwxSY9OOI7ioPTJcsEPO
	 dQn/ZRW4v867pZIgngmpqQMkVUHWU76kvoZ0IJF/0ylrigoNjPlnMYG4w2rlnxRb9SBNb
	 Ocby+lJvmGlHnW1OAWoVrolQ4Kgxyx/YVuqFz4gNAUCOlrXsy+wVdt8K+eqB0p+c5A0To
	 l8X4SAMJpP6+NfQWiKXFGt+fF5Y4dSBMCtzl5XkKPNAJJTu/sySIHk5YZ2ZxcMsXB7krZ
	 XaGuH0gjFd7vtc1ljyG88RR+DbtxJJgm0c3LPxEOUP+N3EdktPXPsHyn1Qi6mPD2fsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLC2s3LR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A358B606A31F;
	Sat,  2 Jan 2027 04:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLC2s3LR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864450;
	b=Ub/wP/0DoD+E3a9al43aq3sas/nmZDsrxRsFy0qaGIZO0/dYSuVMctbDBmGD3KR1KyVf
	 wcXZ1TirJBT3CdtNC6Z/Ez5gJrqZ7fg9d0zUcdWaKLi0rypLT1D39bPjlBHeIJ8kJc2tW
	 mrAy9vz8BwNLxG5aREHbyT1M/vlmioHDwShxBJCIwrvQtJcQT8OKSxBdHpBkuuBi/a3Or
	 0LbYCGJGXn6qOHqgGjb3wUyP7VIuhuc94Lx5TGDUWb8rUQ1baDNf5DehZaWKXf+4KA1Tj
	 IcZSEw2zFBfu8iHQLJcYXlwv1ItbFJ+ghfMy3RAZKcHkVnR3tEvEIwq5tPfF0D4dIgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864450;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=oE6WxhcZ4D06+DaBNVTIee8xrNija/M99ESzRpYoy+Q=;
	b=w8kSYJrrvM+8LyMwCoZutYozMPvrgftvZRuc8Axv2DGqmWRtAcIOhN42EctXjBfk1x7B
	 /b5z7sm6wZqcSY5cJJNwaiX1bSCnMxPKpPiox/9UL5NZN2eK0WQU//+Hw4B4YZs9i3uxn
	 7t6Rirj6UaLEX6/p1D9e5+SusIz/0wEZNXiTBNfLCn7Ne+sL0o+bFPzwbNPDXR7hYcxSk
	 8Xyu64RdoHxEZNh+XRK73Hqo4ianlt4E2jnOWpKbuYYGKv9sZ5YPT/HwKbaX7feJTisrU
	 rcmSXmoiSRqIiORcYJ7KEDa7Qw1MkyUY3Bw8nZT08kktttvyjxVVLYqZsbARo67+o0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA6F71F000C4;
	Sat,  2 Jan 2027 04:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864450;
	bh=oE6WxhcZ4D06+DaBNVTIee8xrNija/M99ESzRpYoy+Q=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XLC2s3LRrTV3mEW0pM5cvwjzbImB+Ni7BqMbsIw/OdHUb/xhfHuQzC0BFc+W7sZMN
	 XkwLYALpBJ2H7dVldAVOrfySvO5q2sI4HGd3Rt62lldnbJYOKfYX/lxD3vM78X9V/x
	 4o2XqwmSt//rkW54tpI9H4qqCHY2LbON9NeohNS6/5X4tZZmkei+Jz9CsLqswHztdx
	 ev4YvR/hbtLXNl5mvdjOY67H3859DlcPK03y9t3c+Yk0osJ65mtBLEmv3O152OuTCC
	 B4znTCK7xYFvSa+VeI6po7csl1ougOwaczjvfu1Js/IYDYvSHTMA0Xyj7/KEKmgWcZ
	 Vj95mpZFmMF/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4480159432;
	Sat,  2 Jan 2027 04:34:09 +0000 (UTC)
From: Mikhail Nezhinsky via B4 Relay <devnull+mikhail.nezhinsky.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] Fix an interpolation overflow and the ncpXXwm474
 table
Date: Sat, 02 Jan 2027 05:34:07 +0100
Message-Id: <20270102-ntc-wm474-v2-0-cafc57b2c2c5@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02Nyw6CMBAAf4Xs2Zpu5aUn/8NwKHWBNVJMi6gh/
 XdbvHicZDKzgifH5OGUreBoYc+TjaB2GZhB254EXyODkqpEdZDCzka8xrzKxbEs60LVigqNEP2
 Ho47fW+vS/Ng/2xuZOQWSMbCfJ/fZZgsmL3UriRL/ugsKKToilKZuUROe+1HzfW+mEZoQwhcIb
 yuCtAAAAA==
X-Change-ID: 20261230-ntc-wm474-96685282e5a1
To: Guenter Roeck <linux@roeck-us.net>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Sebastian Reichel <sre@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, 
 Emil Dahl Juhl <juhl.emildahl@gmail.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, linux-hwmon@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864448; l=1320;
 i=mikhail.nezhinsky@gmail.com; s=20261230; h=from:subject:message-id;
 bh=/N0z4HEVmMoTSwJCcEuRiyWena8m32jN1Ds8eBcuSoQ=;
 b=b/gJg965z8wBeIkrX6BzMekO4xPFWOEmgMzQD7QiN5PdZp1mbYVkypAsyjgtlEqmoN66qTPHR
 oZpG6mxHC5LClOcrjHX4VdQ4dePR9nRU9eL7V/xexQAyp6VIpQflNdW
X-Developer-Key: i=mikhail.nezhinsky@gmail.com; a=ed25519;
 pk=GPXxywd0/I6QsnzylsA6w4lYLXfW18h5IFahcmpO55w=
X-Endpoint-Received: by B4 Relay for mikhail.nezhinsky@gmail.com/20261230
 with auth_id=2051
X-Original-From: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
Reply-To: mikhail.nezhinsky@gmail.com

fixp_linear_interpolate() overflows with tables of ntc_thermistor and of
the Samsung batteries. Patch 1 fixes the helper. Patch 2 corrects the
NCP18WM474 table, whose new values need patch 1.

The series crosses trees: fixp-arith.h has no MAINTAINERS entry of its
own, and its last changes went through Dmitry Torokhov. Guenter, could
you take both through hwmon, if Dmitry and Sebastian agree? Otherwise
patch 1 has to go in first.

AI agents found the problems and prepared the patches and this text.
Compile-tested only, not run on hardware.

---
Changes in v2:
- Move the notes on AI use and testing below "---" in both patches (Dmitry)
- No change to the code
- Patch 1: add Linus Walleij's Reviewed-by
- Link to v1: https://patch.msgid.link/20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com

---
Mikhail Nezhinsky (2):
      fixp-arith: Fix overflow in fixp_linear_interpolate()
      hwmon: (ntc_thermistor) Fix the ncpXXwm474 sensor table

 drivers/hwmon/ntc_thermistor.c | 66 +++++++++++++++++++++---------------------
 include/linux/fixp-arith.h     |  3 +-
 2 files changed, 35 insertions(+), 34 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20261230-ntc-wm474-96685282e5a1

Best regards,
--  
Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>


