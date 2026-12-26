Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253000;
	b=5NBef8HbIyAxX9WrGvO5nQtdraiM0uhWCFZWcWx3mUnvmV5Qifl3gob+b7bWNGC41nRJ
	 g4D6Yl1Xf/CTKkAesH+xUyD3EBrrDVWSQK4Qc6hdorzLM3k5Q75cIKjMZY6aMC1GzHF1M
	 4mPwqkb7smdy27kwmoJrqSTjnSvXKFXPo4Qyjmjnl0Ws1jmMkbSZhMg5F/FrgSBByvBSP
	 +KuQJuxqjbsN9BytDHpXeYm2Z8IY5iAzzJr+9m7eB177Hx559Yk8qLIFY28rzqMB9AbHV
	 szggcSAOO8mBhxg3v0gtXaZIqqN30Sk1gRy74aPwAisyMbcTWHAxCyyylTo20xQyqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IwlOht+nygDVN9Hxp9bbZXXErKpkhBHLhqUgPK3ZbqY=;
	b=dHceUwdztmXCnTe23FG4ceUhNmb+w1WVJQtPcIezWIe4hVvv+6j6F/Ozz7yZhlHZaFYb
	 9tOzlQdGpVOSXjp8Hm20FV0E03HXK32S60rO2PGUBSepv5alm5eOWxClziFQEOOZV7zCw
	 3PRBAIF1gqqycIzaJRvmYYqBmmfZs2mksj3agfbERZwq0sbCMITYKJ8saNr1Er7RsrkRg
	 ZLkEd1K1dXOYp6o6AgIQGjZ9CEIFNBDCQwHEtVCJt7E5TMqkM9I0Ska1g4c/ytppQSarJ
	 wlNZCp2I4ib9dO8WMbN9C84J7Hml4203MffYT5JRXZYQ0SoRbk9e3jK+8GhoAMCLFsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POQ6UpCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46388606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 02:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POQ6UpCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2CBF1F000D9;
	Sat, 26 Dec 2026 02:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252999;
	bh=IwlOht+nygDVN9Hxp9bbZXXErKpkhBHLhqUgPK3ZbqY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=POQ6UpCwn0NvXbYwgec3OTLsxgzpSEFNkTUPP8IwCoei4Lg+/xYwBj1owuyH7PXNa
	 BrtGI+JJRKs9uOYl7qYRHn+fIEer8BWkOHGRk9owtOQ4KNaB9tATSE67cXSeFBrHJE
	 IU7t0US1h6YjNPM8/EY9rKlkU6S/utvSeM2X8XOa3Ar1FWYl6LiUWAaqOuy5Mr3z+L
	 fsbrZx6TdBTtRdkUJJxRXBfkLXxppNTBkJ1AwMImzTv4TwfwkRA1qeoHc/6kp21wKD
	 1nl1gz1Cy4WgFiSQbX3Vj+L8J+zx/wka7zXekgsJpM7NOKpGj0yofb2tY5b9tCzAXD
	 F9/eoslO2P4gw==
Message-ID: <sashiko-outbox-288607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] HID: add Lenovo Legion M600s battery driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261226023231.514759-1-listout@listout.xyz>
References: <20261226023231.514759-1-listout@listout.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 02:43:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: jiffies wraparound and suspend staleness in
  legion_mouse_update_battery()
--

commit c46422380f029c6b5ac68ca49dd46ac0eec1c798
Author: Brahmajit Das <listout@listout.xyz>

HID: add Lenovo Legion M600s battery driver

This commit adds a HID driver for the Lenovo Legion M600s Wireless Gaming
Mouse receiver that exposes battery level, voltage, and charging state via
the power supply framework, caching queries for 30 seconds.

Link: https://github.com/krisgfx9/Wireless-Device-Battery-Monitor/issues/45=
48

> diff --git a/drivers/hid/hid-lenovo-legion-mouse.c b/drivers/hid/hid-leno=
vo-legion-mouse.c
> new file mode 100644
> index 0000000000000..62b548a54be0a
> --- /dev/null
> +++ b/drivers/hid/hid-lenovo-legion-mouse.c

[ ... ]

> +static void legion_mouse_update_battery(struct legion_mouse *lm)
> +{
> +	u8 resp[8];
> +	int ret;
> +
> +	lockdep_assert_held(&lm->lock);
> +
> +	/*
> +	 * Rate-limit queries rather than successes: a sleeping mouse does not
> +	 * answer, and every property read would otherwise wait for the timeout.
> +	 */
> +	if (lm->queried && time_before(jiffies, lm->last_query + LEGION_CACHE_T=
IME))
> +		return;
> +
> +	lm->queried =3D true;
> +	lm->last_query =3D jiffies;

[Severity: Medium]
Can this jiffies-based cache check freeze battery updates on 32-bit kernels
and return stale readings after suspend?

On 32-bit kernels, unsigned long jiffies wraps every ~49.71 days at HZ=3D10=
00.
Because lm->queried is never cleared, an idle gap of ~24.85 to ~49.71 days
makes time_before() return true without updating lm->last_query, serving
stale values (or -ENODATA) for the next ~24.85 days.

Independently, jiffies pauses during system suspend, and the driver neither
registers .resume nor clears lm->queried in legion_mouse_reset_resume().
A read shortly before suspend therefore leaves stale pre-suspend state for =
up
to 30 seconds after resume.

Using a 64-bit boottime timestamp such as ktime_get_boottime() for
lm->last_query would avoid both 32-bit wraparound and suspend staleness.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226023231.5147=
59-1-listout@listout.xyz?part=3D1
