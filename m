Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501626;
	b=4syAyqEKcEGK6SugzHUuS15zVkdGs5ydgAh9pns6Su6jSa7nrp4F8yfDNumDNuaBAMJc
	 qJQ86NhkODTfIZ7m4n5q2aGf60g3ZzZZMGOPGie05AkXZOy8Vlu/OvjlngadG0oZkjU6J
	 35BrLS0z8I3G7Af0GbxJVwhgzgspn9J69eFMfgSUnM2JAN9f7rSoj3iI+KsdxRKlyFZli
	 FQkOiolTi0nsBWQSQcTxxBOUnC7N4HBhpiSUPFIPHADJDNPHQwlGwVyHQdJHLwk6PscZK
	 9SX82riT2qKwwJs2vrSquKMkthidLFSTaSpeYRJd9gPtXnLU1G24v+EDAaL59q9a7rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gsv+lzGJoCxYutwsiXxeN5n5jvQ6z2xHD49cMj3i/QY=;
	b=gXQQMjz8GUw9j6qyYU0Y9QylDUZFGyq5/nWeFZ9Hq6TFMPpb1x1EilkdId5f7LmiRDyp
	 8AvDFwQ7vvZX7BWRGWuxW14dIsvw60DZwH0h4XOVq8lFxc0jYxyIzdHP5OxnnlR6UA4I6
	 xSkYtp3kGkXc88hFtZA7BrJ5x0gUcYOZGov9JIWwYXdJI19ouBBegZaZENAz/LFMJcTeW
	 iJlYpVdoNbZRid+4urMu+FVTE+nnpD7pKay1V+1aCDh4l/B2ONWRu1yY/89q/TzxE2qAp
	 I2S7Bn2tGVZ21fv28/V/eUTnGuVQypixalTFM/y3nZaR2/HvAgfdiIFKcxA8KdOQcgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faKYs0tj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E36606A682
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 10:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faKYs0tj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65B091F01566;
	Thu, 17 Dec 2026 10:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501625;
	bh=Gsv+lzGJoCxYutwsiXxeN5n5jvQ6z2xHD49cMj3i/QY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=faKYs0tjN7VCdZh1LeQ2C8YDythnN8bsqP/uFSEaAscihBnvIZv6dDYUMwCNuGc8/
	 E5q26YGrbO4V73ZGchCyWQN0RwkELWRdeg/h6J8ifBhCGpv9JOSHNh9OB9fte9NPUX
	 JfsJeGvCKBdWNTtm7ZkNHiK07krtAU81zjSanSQ7mEjnIxNb5PycXK75Q3SG18tvNY
	 ufC7aaJXIbe73qs8SFEVgXhT0DYR+3/8H0+yCvx5ZHJ8MTiwFFGNIOK8WJhEu1z8Hy
	 B95SEY03IWQyWRYEcP5mCCbHzPDh/VrM1VracY5agODg1CkY+tTjwlu86OXLdP5FK4
	 /PEw0MzjjvJ3w==
Message-ID: <sashiko-outbox-274948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] HID: hyperx: add battery reporting for Cloud
 Stinger Core Wireless + 7.1
Reply-To: sashiko-reviews@lists.linux.dev
To: Veltos-Core <veltoscore@proton.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261217-hid-hyperx-stinger-v4-3-35f3fdac561e@proton.me>
References: <20261217-hid-hyperx-stinger-v4-0-35f3fdac561e@proton.me>
 <20261217-hid-hyperx-stinger-v4-3-35f3fdac561e@proton.me>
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
Date: Thu, 17 Dec 2026 10:00:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: hyperx: autosuspend cancels unvalidated battery polls
- [Medium] HID: hyperx: hyperx_suspend() drops mute on -EBUSY rollback
- [Medium] HID: hyperx: unbounded 2s battery polling on zero-voltage
  sample
--

commit 663e500d611c734f369cdc809b60b39583e5daad
Author: Veltos-Core <veltoscore@proton.me>

HID: hyperx: add battery reporting for Cloud Stinger Core Wireless + 7.1

This commit registers a power_supply battery device for the Kingston HyperX
Cloud Stinger Core Wireless + 7.1 headset, polling battery state over vendor
feature report 0xff and adding CONFIG_PM suspend/resume callbacks.

> diff --git a/drivers/hid/hid-hyperx.c b/drivers/hid/hid-hyperx.c
> index 57732507d3f78..4c5b9ebb28185 100644
> --- a/drivers/hid/hid-hyperx.c
> +++ b/drivers/hid/hid-hyperx.c

[ ... ]

> @@ -95,6 +201,313 @@ static void hyperx_emit_micmute(struct hyperx_drvdat=
a *drvdata, bool muted)
>  	input_sync(drvdata->input);
>  }
> =20
> +static void hyperx_stinger_battery_work(struct work_struct *work)
> +{

[ ... ]

> +	drvdata->discovery_retries =3D 0;
> +	drvdata->discovery_pending =3D false;

[ ... ]

> +	if (drvdata->battery && new_connected)
> +		schedule_delayed_work(&drvdata->battery_work,
> +				      valid_sample ? poll_delay : retry_delay);
> +	spin_unlock_irqrestore(&drvdata->lock, flags);

[Severity: Medium]
Can a zero-voltage battery response trap hyperx_stinger_battery_work() in an
unbounded 2-second polling loop?

When a connected headset replies with new_mv =3D=3D 0 and a non-FULL status,
valid_sample is false.  This path clears discovery_retries and always
reschedules with retry_delay, never backing off to poll_delay the way
out_resched does after HYPERX_STINGER_DISCOVERY_TRIES.

While the dongle remains active, this repeats USB control transfers and RF
queries every 2 seconds instead of every 60 seconds.

[ ... ]

> @@ -291,6 +757,129 @@ static void hyperx_remove(struct hid_device *hdev)
>  	hid_hw_stop(hdev);
>  }
> =20
> +#ifdef CONFIG_PM
> +/* Caller must hold drvdata->lock. */
> +static void hyperx_stinger_resume_locked(struct hyperx_drvdata *drvdata,
> +					 unsigned long battery_delay,
> +					 bool force_battery)
> +{

[ ... ]

> +	if (drvdata->mute_pending) {
> +		s64 elapsed_ms =3D ktime_ms_delta(ktime_get_boottime(),
> +						drvdata->mute_stamp);
> +
> +		if (elapsed_ms >=3D HYPERX_STINGER_MUTE_DELAY_MS) {
> +			drvdata->mute_pending =3D false;
> +		} else {

[Severity: Medium]
Can hyperx_suspend() silently drop a confirmed mute event when aborting
runtime autosuspend with -EBUSY?

usbhid's hid_suspend() calls the driver's suspend callback before
hid_cease_io(), so the interrupt IN URB stays active during
cancel_delayed_work_sync(&drvdata->battery_work).  If a control transfer in
battery_work stalls long enough for 700 ms to pass after a mute report:

kworker (autosuspend)             <softirq> (IN URB)
hyperx_suspend()
  drvdata->suspended =3D true
  cancel_delayed_work_sync(&battery_work)
                                  hyperx_stinger_raw_event(MUTE)
                                    drvdata->mute_pending =3D true
                                    drvdata->mute_stamp =3D now
                                    /* suspended: mute_work not queued */
  ... (>=3D 700 ms later) ...
  hyperx_stinger_resume_locked()
    elapsed_ms >=3D 700
    drvdata->mute_pending =3D false  <-- KEY_MICMUTE dropped

Expiring mute_pending makes sense after a real suspend where I/O stopped and
POWER_OFF could have been missed, but on the -EBUSY rollback path the IN URB
never stopped.  Dropping mute_pending here leaves userspace microphone mute
state out of sync with the headset.

[ ... ]

> +static int hyperx_suspend(struct hid_device *hdev, pm_message_t message)
> +{

[ ... ]

> +	if (drvdata->type =3D=3D HYPERX_STINGER_CORE_WL) {
> +		spin_lock_irqsave(&drvdata->lock, flags);
> +		if (PMSG_IS_AUTO(message) &&
> +		    (drvdata->mute_pending || drvdata->miss_count ||
> +		     drvdata->discovery_retries ||
> +		     drvdata->discovery_pending ||
> +		     drvdata->power_notify_pending)) {
> +			spin_unlock_irqrestore(&drvdata->lock, flags);
> +			return -EBUSY;
> +		}

[Severity: Medium]
Can runtime autosuspend cancel an initial or retry battery poll before a
valid reading is obtained?

This guard does not block autosuspend when drvdata->connected &&
!drvdata->battery_valid.  When an initial poll returns a zero-voltage sample
(valid_sample =3D=3D false), hyperx_stinger_battery_work() clears
discovery_retries and discovery_pending before scheduling a 2000 ms retry.

Because usbhid's raw request helpers call usb_control_msg() without updating
USB runtime PM last_busy, the default 2000 ms autosuspend timer expires
before that retry runs, so hyperx_suspend() returns 0 and cancels
battery_work.

The same gap exists after POWER_ON in hyperx_stinger_raw_event() and on the
-EBUSY rollback path.  Once cancelled, the power_supply stays stuck reporti=
ng
ONLINE=3D1 with STATUS=3DUnknown and -ENODATA for capacity and voltage unti=
l an
unrelated event wakes the dongle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-hid-hyperx=
-stinger-v4-0-35f3fdac561e@proton.me?part=3D3
