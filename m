Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378814;
	b=Tc1CgYqQNJHucPeM4/OnUDdGOBVFrhQDCld7/S4++82VBEWk61tPEJ5SpuxH+cnvO/rj
	 voktaDOYJY442NaoRl+lkMjfZkebZ64Q55oNCifSVSa40/UEuW4nB8SEfPjQtiG38dNIR
	 LXVbP+bL+EytkQ0FUvFJuHwQClBQkPxapmiQEBTmTQJFpu/UiA/Kb7T8/niMGBZDQ/PEl
	 IaXC+LPgwvGgTv1TU6myPkDXOG5Qv2/Br68yEwxIBP99FVXFN4nX8aTeS7LfVKpzZ22LL
	 8vW1bDe7jL7LCME+uZ4wkhdoYRFb2nW3qAqlQ7/mWR1AZ5e41yXdawAAraBgY3d4GqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EImfRuU/y3o1tsQ5690ExkeXnZiYNnxQowUz5LwAbEI=;
	b=Fjj6F6DCqg4K85HmMd7xKaQvrG6CGoOubFtMVnIMQoV9y0YFewzVXXrVSdRZrozl5I7Z
	 x//Jys+xX+nTGwnNCzVCPQyEvu7V3XYPh0Wki5oGC/Z/5rje6diKmdNPQ1SrickctOY+b
	 3olJuQ3JqyTYgtnUs06dTgy+dvHI8QIlsZSmDI6eNxYxt8c89J4+LYB7DwtEkIikMtNV0
	 kpcbDwNKSPsOyGmWwPL+rKRqJ6n8xgs9Pz4aanws5vOJbzZhpK+twRfk+bxB/6WwAqRO2
	 0x3NotbxkMknxQSvPoDZ2Hg8AGENmGhJYVAzYKu0Trk+4ugz7ZVaUDfmwbTBTL+uSnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiWQNVJg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B13606A31D;
	Tue, 15 Dec 2026 23:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiWQNVJg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2F81F00936;
	Tue, 15 Dec 2026 23:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378813;
	bh=EImfRuU/y3o1tsQ5690ExkeXnZiYNnxQowUz5LwAbEI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kiWQNVJgt/9An+SWJWAWGpGrGk3tO3rJxJv5AgCB+OY0DH+mdHtaLmhk9SpUi9rDk
	 XfmOj1UXBwYgWEvamM1P/ThNS5IxCnFTBkWAkSmqoDCGt08ng0pFrgRHwYAUVNdHUF
	 mB9JOzOCQF0BTSEjlU9kik3ew+GmZK1DW5I8MAAAUnvo/qSlWev368OU3SGsYOalRy
	 mrGkKa3Ck8Cx/tawCPQSDIF2OR5gOwc16uyEWdKGcVs1MEI/2Y1bSeDtpRb58c2AWt
	 MfD4fJ763gF7izBZAjRyNu/cuSGtkE65DxmbNFas6JNvOOgqBLmRNZUznV601tLGEH
	 G6NRq1qrw7/Gw==
Message-ID: <sashiko-outbox-271640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] HID: hid-lenovo-go-s: Keep cfg_setup
 re-queueable across suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215233634.1433248-4-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
 <20261215233634.1433248-4-derekjohn.clark@gmail.com>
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
Date: Tue, 15 Dec 2026 23:53:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: hid-lenovo-go-s: missing Fixes tag for 8f456881ba40 in
  cfg_setup()
- [Low] hid: hid-lenovo-go-s: cfg_setup() rollback leaves stale led_cdev
  state
--

commit f7eaec1d0f04c35e9770ea0e524ad6162734616b
Author: Derek J. Clark <derekjohn.clark@gmail.com>

> HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
>
> hid_gos_cfg_suspend() calls disable_delayed_work_sync() on gos_cfg_setup,
> and the driver never re-enables it. Every later attempt to queue the
> work item fails, so hid_gos_cfg_reset_resume() fails the resume with
> -ENODEV when setup had not finished before a suspend, and the
> configuration attributes and the RGB LED never come back.
>
> Cancel the work item instead of disabling it. Teardown in
> hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
> item is never queued again.
>
> A re-queued setup can reach the RGB path with the classdev already
> registered and the attribute group missing. It would register the
> classdev a second time, corrupting the led list and re-initializing
> live locks. Unregister the classdev when devm_device_add_group()
> fails so the next attempt registers fresh.
>
> Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: A=
dd suspend function and gate access under bool.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>

[Severity: Low]
The cfg_setup() rollback fixes partial RGB registration introduced by
8f456881ba40 ("HID: hid-lenovo-go-s: Move attribute init to after device
query").  Should this also include:

  Fixes: 8f456881ba40 ("HID: hid-lenovo-go-s: Move attribute init to after =
device query")

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index cbcd3c7622b52..53974522783c1 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c
> @@ -1606,6 +1606,9 @@ static void cfg_setup(struct work_struct *work)
>  	if (ret) {
>  		dev_err(&drvdata->hdev->dev,
>  			"Failed to create RGB configuration attributes: %i\n", ret);
> +		/* Roll the classdev back so a re-queued setup registers it fresh. */
> +		devm_led_classdev_multicolor_unregister(&drvdata->hdev->dev,
> +							&drvdata->led_mc);
>  		goto update_kobjects;
>  	}

[Severity: Low]
Does unregistering drvdata->led_mc here leave stale state in led_cdev if
cfg_setup() runs again?

led_classdev_unregister() calls led_set_brightness(led_cdev, LED_OFF),
overwriting led_cdev.brightness from the 0x50 set in hid_gos_cfg_probe()
to 0.  Without brightness_get, re-registration keeps it at 0, so writing
multi_intensity turns the LEDs off.

led_classdev_unregister() also sets LED_UNREGISTERING in led_cdev.flags
(never cleared on re-register) and leaves led_cdev.dev non-NULL.
Clearing LED_UNREGISTERING, resetting led_cdev.dev to NULL, and restoring
led_cdev.brightness to 0x50 before re-registering would keep it clean.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215233634.1433=
248-1-derekjohn.clark@gmail.com?part=3D3
