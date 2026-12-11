Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959626;
	b=luDLq1JcaK1jiRdkAwj+lT7M+B+tWXnlSc+g9t5kuGCbW6XqamCEx8EA1VU/SfQu2Zjz
	 HGXMBFaoykOBclQmBhVNnRZrBl4Gga5o9dIhYWFvrEHg3pxGNtHQq92VD0DVXlc6H/ppJ
	 W+68t9AQnOxnqJgAT6Wi2atrTOBad+wfWnlLetvcWywv3qMHBhDVBQnw6ijyaBfQ8CJtA
	 fJ4zhkXnIrYndSP34r57pLZb2eJpwi9Kat/5NpB2yjU1LR03GUc+1bYPGzcmM/eLDZYUg
	 l2eTOsuZbvBIUm//goUjeRd9vQPqwY05XCzsVc5PqRnCAoJDSuJr6rS6QafrxS081Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4lQ57GhWrlE39UASjWanl+cuc5IPR5OHCq90wBoM+14=;
	b=Nss4/HmUKfyNqaDHkHjfGyNuy8w7vjWJRTFcNwcr8foMSb5imRnVqYUXYviCmLMo5wEx
	 hLcpJcqMekXqXxvxtFdudIHSEXD8q1LlizHV9pkaR6Z/VOLTxtQRUVUIdKXuLKSF+BeoL
	 fnzIzEGA3tjBZbpGsiCYprkNV9qWWzKs7ejQFVt5axqVAX/Iby3+RjdQM9kh7jzLPorHZ
	 /f8C/knkX8NHH4TaZ5ydf6qC4VXH2b/AWIsFPTZ6TxOPeHtuUCjJc0OKORfPCJMwb0mex
	 ZXhROG1o+FKM2OieYIsonu/MnJUk2GHiI4wUN5o9oRtUSLLAmjDDsOjF4Fij63dT5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMoaU2cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5364606A31A;
	Fri, 11 Dec 2026 03:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMoaU2cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB4C1F0092B;
	Fri, 11 Dec 2026 03:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959626;
	bh=4lQ57GhWrlE39UASjWanl+cuc5IPR5OHCq90wBoM+14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PMoaU2ccGCrEKE2e5qXjBtMrk7YrYi8Fz6WnsUc9rWF9QAMoXEeULal6ZowvDMuPz
	 PiiqtyWS3zXKUVW7ZwAVo3mXEFNzd9xI4PT2cFeVGW0R5ryn1XwL8lkHkULMYDGfxV
	 JQSFcVj2uw+ej2hfgb5GxBkt0ApQjJq3P8D5nys8zQZ2XMV4q6xBMb7aASDumN9ZBy
	 ZtVycJuDGyIi+GV6/fsff1BxkZquJby/fPCWYlIlG2FwaM1jJUD5VscojcMIzLm2rn
	 bgPOB1HssVpd6J/LjfxAVhQDdu3id8LwA5fzVOUtoP0rmkAI8sVXHnjUL8dVnxYaZ0
	 BfcJL5hWXMEUw==
Message-ID: <sashiko-outbox-262507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] HID: hid-msi: Drain in-flight MCU traffic before
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211030844.1379480-7-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
 <20261211030844.1379480-7-derekjohn.clark@gmail.com>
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
Date: Fri, 11 Dec 2026 03:27:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: hid-msi: cfg_resume_fn() opens suspended gate before
  post-reset resync
- [Low] HID: hid-msi: plain suspended writes race with READ_ONCE() in
  cfg_setup_fn()
--

commit 7523e2cb887b5df560412972461f27f82b0e69ef
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Drain in-flight MCU traffic before suspend

This commit adds a suspended flag guarded by rom_mutex and cfg_mutex to
block MCU traffic during suspend and resume, returns -ETIMEDOUT on reply
timeouts, and waits out any pending orphan ACK in claw_suspend().

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index bca285257aabf..f8ffb6e0067de 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1884,6 +1902,12 @@ static void cfg_setup_fn(struct work_struct *work)
>  update_kobjects:
>  	/* Pairs with smp_store_release from cfg_resume_fn */
>  	if (smp_load_acquire(&drvdata->resync)) {
> +		/* Suspend cut this pass short; resume reschedules setup,
> +		 * so do not burn a retry on -EBUSY.
> +		 */
> +		if (READ_ONCE(drvdata->suspended))
> +			return;

[Severity: Low]
Can this lockless READ_ONCE(drvdata->suspended) race with the plain
drvdata->suspended =3D true store in claw_suspend()?

claw_suspend() sets drvdata->suspended before calling
cancel_delayed_work_sync(&drvdata->cfg_setup), while cfg_setup_fn() holds
neither rom_mutex nor cfg_mutex here.  Using WRITE_ONCE() for the stores
in claw_suspend() and cfg_resume_fn() would pair with this READ_ONCE()
and avoid a KCSAN data race.

[ ... ]

> @@ -1912,6 +1936,10 @@ static void cfg_resume_fn(struct work_struct *work)
>  	struct claw_drvdata *drvdata =3D container_of(dwork, struct claw_drvdat=
a, cfg_resume);
>  	bool gp_registered, rgb_registered, resync;
> =20
> +	scoped_guard(mutex, &drvdata->rom_mutex)
> +		scoped_guard(mutex, &drvdata->cfg_mutex)
> +			drvdata->suspended =3D false;
> +
>  	/* Pairs with smp_store_release from claw_resume in process context */
>  	resync =3D smp_load_acquire(&drvdata->resync);

[Severity: Medium]
Can clearing drvdata->suspended here allow stale RGB state to overwrite
the MCU's reloaded ROM profile before cfg_setup_fn() finishes resyncing?

On reset-resume, cfg_resume_fn() opens the suspended gate 500 ms before
cfg_setup_fn() runs (and longer if cfg_setup retries).  During that
window drvdata->resync is still true, but neither
claw_led_brightness_set() nor claw_write_rgb_state() checks it:

resume / setup work               LED write / rgb_queue
claw_resume(hdev, true)
  resync =3D true
  schedule cfg_resume (+500ms)
cfg_resume_fn()
  suspended =3D false
  schedule cfg_setup (+500ms)
                                  claw_led_brightness_set()
                                    mod_delayed_work(rgb_queue, +50ms)
                                  claw_rgb_queue_fn()
                                    claw_write_rgb_state()
                                      <-- writes stale RGB state to MCU
cfg_setup_fn()
  claw_read_rgb_config()
  rgb_enabled =3D true

If an LED brightness or multi_intensity write arrives in that window,
claw_write_rgb_state() pushes pre-reset frames (for example all-zero
frames when rgb_enabled was false before suspend) onto the MCU.
cfg_setup_fn() then reads back those overwritten frames and resets
rgb_enabled to true on top of them.

Checking drvdata->resync in claw_write_rgb_state() (or keeping the gate
closed until resync finishes) would prevent writing stale state during
resync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030844.1379=
480-1-derekjohn.clark@gmail.com?part=3D6
