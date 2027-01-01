Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795508;
	b=M+mQMwHiCxE9GEyVPvsELeDgAC9IYmdIHyoqzusG6ZYRCZj+tBb9F4tfagAWNStoOEHf
	 5Vb8VtkL8JMuwpqZAHc3JfV4XNHMsDIJFMKfyUr3+trUhKxL7wCDAXALYX67w6LydIrwB
	 vZcG8764Ij/AErwGbEjcuPUU32tQZ4CK2pkV54bMn+/4aIXhp1Y8x195LI8zv+GkgxwOH
	 HdVJ5qgUHJZduzBStgRkBXMi2BxZTmFmDZoajGougvVesJ9LDIXHgE0Tb73oJ1UaaYOyv
	 d3asCjKxfF2IrNity+sLH+JAhUyNn3gOtzp1W4NJavswwdejR9YakWShQnZlmcJn9BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+5Zz/yqSG4HqHR5u2Nw05RPqU+lrmVFRzetLCcbNbss=;
	b=fwTnuLJZTgu57uR7uiP+wK8oHn8ZoVge/dT4LwPA67XGvbNdlgUhR1bcwP8H8JMWM6zh
	 C7yv6ItMRWGjXlBhSCi6l01S72i4YbI8lSX0B5kGZsW4GrNqPXG3nwRz9ngjMH916SvnI
	 2POuU5h4c2PzZ8k2dimEdELm9vXZMjZO05LlLyzNbC3nEsnr7ahBSqDiVydmykGwybgID
	 uhnzJ7W5FF5DgjhqrZjGcXr4gZsvMARxsK+5EQ6udwkvsLGue99tRRj6UNNg5jYWpDpxA
	 5z92x7koTvEG2vrW+5LvLBHK0zq+wDDsHvui8G2JmCzdiavZzRRVqBD/aB3CBMYxzwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0GkrebI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF55B606A31F;
	Fri,  1 Jan 2027 09:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0GkrebI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968A31F000C4;
	Fri,  1 Jan 2027 09:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795508;
	bh=+5Zz/yqSG4HqHR5u2Nw05RPqU+lrmVFRzetLCcbNbss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d0GkrebIoi94zVPYD7g3c9VOBhmcG8cd127knKXYXcPbm9K2WWH7Qao/cM39h61Qv
	 07duT1MU3rT5y+SqhXl893VafCHdEq9kNazST62rdto+3g0N2jI7+od+OvcRxIskqy
	 kYf8shJDppqWmsuMjRUIKGqy4gvOBfnWHeANIRVwLM5dPRCcJRzUpQ8ihAus5kjD33
	 FY3HNPkP9MR2WmWnUA/KaFZyifbNZ2TEesioG0PQNZenORLM6H6p/AHdpFaUxkkDOR
	 /7N08pQ6ew0/5i8elBsa13gIu69ScHxDgtaQaQ/27A0LFbwHEu7Y09pOtbtxXeoICt
	 S8j5aISt/WJtA==
Message-ID: <sashiko-outbox-294629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/8] HID: hid-lenovo-go-s: Keep cfg_setup
 re-queueable across suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101084032.2345285-4-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
 <20270101084032.2345285-4-derekjohn.clark@gmail.com>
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
Date: Fri, 01 Jan 2027 09:25:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: hid-lenovo-go-s: cfg_setup() clears internal
  LED_UNREGISTERING flag
--

commit 1fb0528995e71d7763945817314d28a589350c7e
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend

This commit switches hid_gos_cfg_suspend() to cancel_delayed_work_sync()
so gos_cfg_setup can be re-queued after resume, and unregisters the
multicolor LED classdev on attribute group creation failure so a retry
registers cleanly.

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index 612f994d9ecdc..fae871031896c 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c
> @@ -1594,6 +1594,9 @@ static void cfg_setup(struct work_struct *work)
>  	if (rgb_registered)
>  		goto update_kobjects;
> =20
> +	drvdata->led_mc.led_cdev.brightness =3D 0x50;
> +	drvdata->led_mc.led_cdev.flags &=3D ~LED_UNREGISTERING;

[Severity: Low]
Should a leaf driver clear LED_UNREGISTERING directly?

In include/linux/leds.h, the lower 16 bits of led_classdev.flags
(including LED_UNREGISTERING) are internal status flags owned by the LED
core, and led_classdev_unregister() is the only writer across the tree.
Clearing this bit in cfg_setup() couples the driver to private LED core
state and still leaves other post-unregister fields like led_cdev.dev
stale until the next registration.

Consider zeroing and re-initializing drvdata->led_mc (while preserving
subled_info) before registering, or clearing LED_UNREGISTERING inside
led_classdev_register_ext() if in-place re-registration is meant to be
supported.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101084032.2345=
285-1-derekjohn.clark@gmail.com?part=3D3
