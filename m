Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958798;
	b=e8gPvJ1KdB8RvRJn07Aa8h3yzI+dN7UBaTqQdyUjPDm5y337ADLrlfAe0RSf3YKSu/t/
	 8J97XNULgM2PT+yuf9PPLCeAGgGYKIEz2LNMZElwwvd5mk23bg+89rLLXSnIzdp95wlvq
	 6XsriQi/iFx0Z023nI2WLCB/31cQixdy68jZ/99f6z53O4QGd2c4nHPid3Zqyo/pF68Mc
	 lT5HP0e9petYhp69hftgOTOc5i4LcLGYGr6S5WfrFVoS+xKL+LlGC4tpLyLkT2F1Bd3cL
	 Q16JohgB8AZ1q3TrI37m0TluXCrYrsTUy+nUyBgz96hJMmjXQ0/uxc4b1QNsoc3Hlag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rtFbmzSzJKPdoEtDeI07hwVr/COb7Ca2ex+7vGAtYCA=;
	b=DuA/CgFt0pwA1K7rAEoAPFSHYUv3DexQ4z1+pPrln8bl11b/up2w37RTwrwPROJVn4qd
	 63HgTH6V8FfvD9N+8hEKLclkAWrqx5ePCIED5dEbzQBfGPgEpV4eiaD39GQyD9PLYg800
	 gYBps4aN94JCyFjf0uapc7tD5rNB2EUOqpulRxpB//KKxHwBucDu5lvEfqScqKIYY2FcZ
	 XwalfKI+y/fkVugfsJNZg5rjkmy7imYv+UqprCbqDIAJoljuXlZIpexT/g4RNUkq5v0DP
	 BsCmV8Kt7k6sg5/UofxfZ97HFZbMN+0VPaYmfbi10P1KSABO4LRmcbqMXqIoKOZxj5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJd81oJP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E401606A330
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJd81oJP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 185351F0093B;
	Fri, 11 Dec 2026 03:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958798;
	bh=rtFbmzSzJKPdoEtDeI07hwVr/COb7Ca2ex+7vGAtYCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UJd81oJPMPr+ubz780KpaP35ePy0+6zAmuVTuguCPy7IKfN4B+Kdqp6Hz/3LLgL5z
	 sZjZEHgUx0y2uRvO3W1GnWCE7WfbPRgwaBx29I793qSrHSCWTM6+hZnAFwpclaWZMV
	 3ok42q2p4T4K4CTuNv+tAnvC9guc0Wtt67nUHqZfdFzBfTr771khFV7XIhZwHGbpMS
	 OxOf8HxFMtM2OfXhJbeur+el2bINU8J2n1Z/zgDE2v3BJrgcM1TbRpr9vsGy/r+1vn
	 0KsfE8ujxaTwErxixIq6jqFzew7O0ukjkgvFQ7hs93RSKgrudPhMffpviMxVngmsfM
	 UYWAweVDCsaRg==
Message-ID: <sashiko-outbox-262434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/44] HID: pidff: Automate effect detection in
 pidff_find_effects
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-11-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-11-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:13:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: pidff: stale dev->ffbit left set on error in
  pidff_find_effects()
- [Low] HID: pidff: pidff_find_effects() uses hid_info() instead of
  hid_dbg()
--

commit 43be903f5b02a333fb9baad11ad699aa1c43b321
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Automate effect detection in pidff_find_effects

This commit replaces the per-effect bit setting in pidff_find_effects()
with a lookup table and a helper inside the existing effect validation
loop.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index 108f4f7db8854..b25acdeb41ea3 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c

[ ... ]

> @@ -1375,40 +1385,12 @@ static int pidff_find_effects(struct pidff_device=
 *pidff, struct input_dev *dev)
> =20
>  		if (ste->usage[index].hid !=3D cte->usage[index].hid)
>  			goto find_effects_err;
> -	}

[ ... ]

> +		hid_info(pidff->hid, "found ff effect: 0x%0x\n", ff_effect);

[Severity: Low]
Should this hid_info() be hid_dbg()?

Other descriptor discovery loops in this file, such as
pidff_find_special_fields(), use hid_dbg().  Using hid_info() emits up to
11 raw hex lines on every device probe, including effects that fail later
validation in this loop or are cleared in pidff_init_fields().

Also, "0x%0x" has a zero-pad flag without a field width; "0x%02x" was
probably intended.

> +		set_bit(ff_effect, dev->ffbit);
> +		if (pidff_is_pid_periodic(i))
> +			set_bit(FF_PERIODIC, dev->ffbit);
>  	}

[Severity: Medium]
Does this leave stale bits set in dev->ffbit when a later effect fails
validation?

Previously, all entries in pidff->type_id[] were validated before any bits
were set in dev->ffbit.  Now, if an earlier entry passes and a later one
jumps to find_effects_err, the bits already set are never cleared by
pidff_find_effects() or hid_pidff_init_with_quirks().

Because hidinput_connect() ignores hid->ff_init() errors and still
registers the input_dev, userspace can observe those leftover capability
bits through sysfs capabilities/ff and EVIOCGBIT(EV_FF, ...) even though
force-feedback initialization failed.

Clearing dev->ffbit with bitmap_zero(dev->ffbit, FF_CNT) on the error
path, or keeping validation in a separate loop, would avoid this
regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D10
