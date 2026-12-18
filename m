Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573265;
	b=QpK0Z+yalIDntL2ltQVoG4n/fYQN1a4i2KMStROJgmHIzHzUUh260gYmqoS3DXCqfNK5
	 wJqroc63wqSFxkiYANcFX/iYUWzhDeF4cd5a6p8XkTivV5noRXn7NEZUli2Ym0K/DnKPd
	 Nd7nn47cc3qmjkgLtsh3W8GI8onZQtkIb2Xp1fh8oST66dKlzKsaxvwoPlnptjKXJ4QOS
	 Q52OWfHL9P4rKr5tUe1DzAnR1VL+bIPDjVtDyIYTU6XuYMX+KNkYosKo6LyGWq5ItbCma
	 pTAi5aLTpXN6Dpm2LO61ujL48MPuxiT6GwBkdiHpJXfgUiivmsxB+iBS+yKczHTcdgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E4FPCda/ih/mpSWkW9vDpo0YuxiMdGqKq6NA8ySjyA8=;
	b=n8uyC+zMeUeqzu0hd311wasWPOSfkYpWGOCBGZNPEIalRf4y/CajldzvTiH558LUKPWS
	 jhGHBKDGJylXEAqvgpr6tC4nW6nVQl7XHvsdjS9gT5ciP1pbnidbgdMnQPv0ixC6Qqmgv
	 IWdHQbxty5SpOJCf3OT+2677up/VJ805rcKhh7LUroYPTJHXOan8HA1m8ZSNZ6s2yktDZ
	 htqQ8m3+8VN4fiY4suR/d3z85luvXUNnQGgdS8bqhpoBcNm8S2EwB4Tfb7NnQUZu791tT
	 MykoypbnhuXDOPciA8m8/TPuGbnsVLF3Zj4BVQM/e/qSyTREkt3n55xP+KadkYKknDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4otpLSK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45601606A31D;
	Fri, 18 Dec 2026 05:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4otpLSK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A70CB1F000D9;
	Fri, 18 Dec 2026 05:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797573264;
	bh=E4FPCda/ih/mpSWkW9vDpo0YuxiMdGqKq6NA8ySjyA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c4otpLSKFNDLjw1L5s/WHoMH7JAvcOB1GoMhTg4kp9vJaxMoI5Lq3B/CtpJtvtV/m
	 k5FGA1MT1tgcy6V4xpaOeDCoGVE+stYDBSm4NDHC7JtXrKyQKMWgILUewp0pIx2+uz
	 TkwPLfxlEGqF/ZMyDHWJa0pbHKLne/QUjSHH8KWpBn0KdFoZrBgWniHRrYgwKT4z5U
	 RBoTWH/UOKRBIpna6gFkCHi/Lz1/JaWVc+LDfK8FkWlAj2xzOUKXXD0HuCL4l0LkQt
	 biNbhyoO2tRG2D1QD4TqB9L4+5G+GhIVCwiM91FPzHLVXI37rqX6HfHBdERvM4Fd3D
	 TZNKXuAV6+Pvg==
Message-ID: <sashiko-outbox-276792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/9] HID: hid-msi: Defer RGB updates while the MCU is
 suspended
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218052854.3224704-8-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
 <20261218052854.3224704-8-derekjohn.clark@gmail.com>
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
Date: Fri, 18 Dec 2026 05:54:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: hid-msi: sticky LED_UNREGISTERING flag after
  cfg_setup_fn() rollback
- [Low] HID: hid-msi: TOCTOU race on rgb_dirty outside frame_lock in
  cfg_setup_fn()
--

commit b31bfb340916b2736413b8fdda3ce74c5f6d75ac
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Defer RGB updates while the MCU is suspended

This commit adds retry handling to the RGB queue worker for busy and failed
writes while holding off during a resync, and snapshots pending LED class
color values instead of publishing stale ROM state after a resync.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 248b3a7232947..1d02a99019948 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -2016,7 +2056,12 @@ static void cfg_setup_fn(struct work_struct *work)
>  	if (was_resync && rgb_ready && rgb_registered) {
>  		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
>  		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
> -		claw_rgb_publish(drvdata);
> +
> +		/* Pairs with smp_store_release from claw_rgb_schedule_locked */
> +		if (smp_load_acquire(&drvdata->rgb_dirty))
> +			claw_rgb_snapshot_color_locked(drvdata);
> +		else
> +			claw_rgb_publish(drvdata);
>  	}
> =20
>  	if (clear_resync)

[Severity: Low]
Can checking drvdata->rgb_dirty outside frame_lock here race with an active
LED trigger or software blink?

While sysfs stores hold led_access or check drvdata->resync, LED software
blink invokes claw_led_brightness_set() from softirq context without holding
led_access or checking resync:

CPU0 (cfg_setup_fn)               CPU1 (<softirq>)
lock(&led_cdev->led_access)
smp_load_acquire(&rgb_dirty) =3D=3D 0
                                  led_timer_function()
                                    ...
                                      claw_led_brightness_set()
                                        lock(&frame_lock)
                                        rgb_brightness =3D brightness
                                        claw_rgb_schedule_locked()
                                          rgb_dirty =3D true
                                        unlock(&frame_lock)
claw_rgb_publish()
  lock(&frame_lock)
  subleds[0..2] =3D rgb_color  <-- overwrites with stale ROM color
  unlock(&frame_lock)

claw_rgb_publish() then overwrites subled_info with the stale MCU ROM color
even though rgb_dirty is already true, clobbering the pending LED class
color before claw_rgb_queue_fn() snapshots and sends it to the MCU.
Acquiring frame_lock once under led_access and checking rgb_dirty inside
the same critical section that snapshots or publishes closes this window.

[Severity: Medium]
Does the rollback path earlier in cfg_setup_fn() leave LED_UNREGISTERING
stuck in drvdata->led_mc.led_cdev.flags across registration retries?

drivers/hid/hid-msi.c:cfg_setup_fn() {
	...
		ret =3D device_add_group(drvdata->led_mc.led_cdev.dev,
				       &claw_rgb_attr_group);
		if (ret) {
			dev_err(&drvdata->hdev->dev,
				"Failed to create RGB attrs: %d\n", ret);
			led_classdev_multicolor_unregister(&drvdata->led_mc);
			goto try_commit;
		}
	...
}

led_classdev_unregister() sets LED_UNREGISTERING in led_cdev->flags, and
re-registering the same struct via led_classdev_multicolor_register() never
clears it.  Because rgb_registered stays false, a subsequent cfg_setup_fn()
run (scheduled by cfg_resume_fn()) re-registers drvdata->led_mc with
LED_UNREGISTERING still set.

Once that retry succeeds, claw_led_brightness_set() (which checks
LED_UNREGISTERING since commit "HID: hid-msi: Track queued RGB state with a
dirty flag and sequence counter") returns immediately on every call,
silently dropping all brightness and multicolor intensity updates until
driver reload or reboot.  Clearing LED_UNREGISTERING from
drvdata->led_mc.led_cdev.flags after the rollback unregister avoids leaving
the flag stuck.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797555152.gi=
t.derekjohn.clark@gmail.com?part=3D8
