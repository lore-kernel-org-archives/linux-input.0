Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078005;
	b=M3jokdF0MrKSJAkVRnYE5kraDYQVEyZgQs8CbdLLxX9JrcCg3QzlC3u/GyifC2blrCtm
	 huwaCnDBDTpWXqD7Dr2srQ/4BqqQCUUeELG0vtZh9uwyTL+JepbkExVxGOoMyKBlImjnr
	 IgRZoiGMg0xINwux582vhO4LbGJ5KWvdSQvg9+E2bL/jymBjo34NPxT5kXLevJJ69GzfV
	 Q7Mlu3bOc8pZA9akFOsemDke1ihFmjELBKYZ+DwWcN8RgwmPKpT5NkEt8PYnmycv728Ly
	 MbfiA887N4V2eYbW1s7LNLZyFFl/4LRWLMCf2NbWUvLOK6+0sSV487iWBhfn15Ye09Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078005;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NCB8ALgvLZX1UQtObwx1Jq5plhvxPUcxnsrCb5NKSdw=;
	b=fGnIHz7JYBp7qmJRX3ZiaQskg05k2TYjY0M7EIWE9DwJEQ7Bhtokn5Izy5mmS9l13WAi
	 zB2PBnnidMg/8P8oCU2Rl3+F28FJCSsj3nHDNmDnaO6xMU19clvgT+fpwQTzJslKY+MM2
	 +5TTXuzsxuz/ovbTv6SfrXS2G5LpV3h4mhXJo2pk1CQI6xgDIzUNBOwyIuRRCFZ9wLsdV
	 EhSf6z1ckxdCK314xAV4O0+gjxahEYhLE/gmN+g6BHtpjRiEgFD6wK1ccTMM7Lo3cGOOi
	 Hn2Wpcv6Z/dr1wRMNBcJ8w67keWSuq2lyrjj2QRoJkg4ltvZ6S6PuaBKe80WPfZXBug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nktMiB3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCA9606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 12:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nktMiB3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE27B1F01562;
	Sat, 12 Dec 2026 12:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078005;
	bh=NCB8ALgvLZX1UQtObwx1Jq5plhvxPUcxnsrCb5NKSdw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nktMiB3EdvSyyk0tadjax7+Jc8qTombF937tGE18juH4h68Nmj+r8Oh7RYmQ+Tjz6
	 Ie3Id9bhMcLLv2zYcjs4Z8VdrNfAKflM4MyV18aV/W+EctT78Q4kqRxvyXB1Rxt4iU
	 NjVIErf4nbmFJ4ezcxWWFA5ZQuNELhPFvOH1zMjV0jCa4woRoPGYRfWtdyFprcyc+h
	 l6pwQdodJY/32nb6Zx2glShohLVtuQ/HQTQOFKRooVLaXigN1fZPkzyMmuRcCuaH2F
	 HE4wckE+qeQCpAv5MpNsA8XoNBWRmOIpqNfunPAJRMPxzqC5FB+c3WkDNodye8Cxhx
	 35wb7g7i757KQ==
Message-ID: <sashiko-outbox-265527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] HID: hyperx: add battery reporting for Cloud
 Stinger Core Wireless + 7.1
Reply-To: sashiko-reviews@lists.linux.dev
To: Veltos-Core <veltoscore@proton.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212-hid-hyperx-stinger-v1-3-f8a97dee9508@proton.me>
References: <20261212-hid-hyperx-stinger-v1-0-f8a97dee9508@proton.me>
 <20261212-hid-hyperx-stinger-v1-3-f8a97dee9508@proton.me>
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
Date: Sat, 12 Dec 2026 12:20:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: hyperx: battery_work() races with power reports and
  stays armed
- [Medium] HID: hyperx: battery notifications fire after suspend or
  removal
- [Medium] HID: hyperx: mute reports dropped across USB suspend and
  resume
- [Low] HID: hyperx: poll-detected disconnect leaves mute_pending armed
--

commit ed04e749f659761c0384b308297ca714594690cf
Author: Veltos-Core <veltoscore@proton.me>

HID: hyperx: add battery reporting for Cloud Stinger Core Wireless + 7.1

This commit registers a power_supply battery device for the Kingston HyperX
Cloud Stinger Core Wireless + 7.1 headset, polling the dongle over vendor
feature reports while connected and adding PM suspend/resume callbacks.

> diff --git a/drivers/hid/hid-hyperx.c b/drivers/hid/hid-hyperx.c
> index 2bf520f4b19ba..37ed3247126f 100644
> --- a/drivers/hid/hid-hyperx.c
> +++ b/drivers/hid/hid-hyperx.c

[ ... ]

> @@ -93,6 +178,255 @@ static void hyperx_emit_micmute(struct hyperx_drvdat=
a *drvdata, bool muted)

[ ... ]

> +	spin_lock_irqsave(&drvdata->lock, flags);
> +	if (no_reply) {
> +		if (drvdata->connected &&
> +		    ++drvdata->miss_count < HYPERX_STINGER_MAX_MISSES) {
> +			if (!drvdata->removed && !drvdata->suspended &&
> +			    drvdata->battery)
> +				schedule_delayed_work(&drvdata->battery_work,
> +						      retry_delay);
> +			spin_unlock_irqrestore(&drvdata->lock, flags);
> +			goto out_free;
> +		}
> +		drvdata->miss_count =3D 0;
> +		new_connected =3D false;
> +	} else {
> +		drvdata->miss_count =3D 0;
> +	}
> +
> +	old_connected =3D drvdata->connected;
> +	old_valid =3D drvdata->battery_valid;
> +	old_status =3D drvdata->charge_status;
> +	old_cap =3D drvdata->capacity;
> +
> +	drvdata->connected =3D new_connected;
> +	drvdata->battery_valid =3D new_connected;
> +	if (new_connected) {
> +		drvdata->charge_status =3D new_status;
> +		drvdata->voltage_mv =3D new_mv;
> +		drvdata->capacity =3D new_cap;
> +	}

[Severity: Medium]
Can an in-flight hyperx_stinger_battery_work() poll clobber a concurrent
power event?

kworker                           <softirq>
hyperx_stinger_battery_work()
  hid_hw_raw_request(...)
  msleep(100)
  hid_hw_raw_request(...)
  /* new_connected =3D true */
                                  hyperx_stinger_raw_event(...)
                                    spin_lock_irqsave(&drvdata->lock)
                                    drvdata->connected =3D false
                                    drvdata->battery_valid =3D false
                                    spin_unlock_irqrestore(...)
  spin_lock_irqsave(&drvdata->lock)
  drvdata->connected =3D true       <-- overwrites power-off
  schedule_delayed_work(...)

Because the USB transfers and msleep() run outside drvdata->lock without a
power-event generation counter, a poll that started before a power-off repo=
rt
can flip drvdata->connected and drvdata->battery_valid back to true, publish
stale battery readings, and re-arm 60 s polling until two misses disconnect
it again.

In the opposite direction, a stale no-reply completing after a power-on
report increments drvdata->miss_count to 1, halving the 2-miss hysteresis so
a single transient miss disconnects the headset.  In addition,
hyperx_stinger_raw_event() never cancels drvdata->battery_work on power-off,
leaving an armed poll timer to run while disconnected.

Incrementing a generation counter under drvdata->lock on power reports (and
cancelling battery_work on power-off) would let the worker discard stale
results.

> +	changed =3D (old_connected !=3D new_connected) ||
> +		  (new_connected && (!old_valid || old_status !=3D new_status ||
> +				     old_cap !=3D new_cap));
> +	if (old_connected !=3D new_connected)
> +		hyperx_set_wireless_status(hdev, new_connected);
> +	if (changed && drvdata->battery)
> +		power_supply_changed(drvdata->battery);
> +	if (!drvdata->removed && !drvdata->suspended &&
> +	    drvdata->battery && new_connected)
> +		schedule_delayed_work(&drvdata->battery_work, poll_delay);

[Severity: Medium]
Should hyperx_set_wireless_status() and power_supply_changed() also be
guarded by !drvdata->removed and !drvdata->suspended?

hyperx_suspend() sets drvdata->suspended while leaving drvdata->battery
non-NULL and waits in cancel_delayed_work_sync(&drvdata->battery_work), so
an in-flight poll can still call power_supply_changed() during suspend, whi=
ch
invokes pm_stay_awake() on the wakeup-enabled battery device and queues
changed_work.  Both suspend and removal can also still reach
hyperx_set_wireless_status().

The same missing removed/suspended check affects hyperx_stinger_raw_event()
for power reports arriving before hid_cease_io() or hid_hw_close(), and
hyperx_stinger_battery_work() also does not recheck those flags after
msleep() before issuing the blocking HID_REQ_GET_REPORT transfer.

[ ... ]

> @@ -100,7 +434,7 @@ static void hyperx_stinger_mute_work(struct work_stru=
ct *work)
>  	unsigned long flags;
> =20
>  	spin_lock_irqsave(&drvdata->lock, flags);
> -	if (drvdata->mute_pending && !drvdata->removed) {
> +	if (drvdata->mute_pending && !drvdata->removed && !drvdata->suspended) {
>  		drvdata->mute_pending =3D false;
>  		hyperx_emit_micmute(drvdata, true);
>  	}

[Severity: Low]
Will hyperx_stinger_mute_work() still emit a spurious KEY_MICMUTE after a
poll-detected disconnect?

Unlike the power-off path in hyperx_stinger_raw_event(),
hyperx_stinger_battery_work() clears drvdata->connected on a two-miss
disconnect without clearing drvdata->mute_pending, and
hyperx_stinger_mute_work() does not check drvdata->connected.  If the
power-off report is lost over 2.4 GHz and the second missed poll lands insi=
de
the 700 ms mute debounce window, the deferred shutdown mute still fires and
desynchronizes userspace mute state.

[ ... ]

> @@ -171,7 +513,7 @@ static int hyperx_stinger_raw_event(struct hyperx_drv=
data *drvdata,
>  		 */
>  		spin_lock_irqsave(&drvdata->lock, flags);
>  		if (muted) {
> -			if (!drvdata->removed &&
> +			if (!drvdata->removed && !drvdata->suspended &&
>  			    (!drvdata->have_mute_state || !drvdata->muted)) {
>  				drvdata->mute_pending =3D true;
>  				mod_delayed_work(system_percpu_wq,

[Severity: Medium]
Does checking !drvdata->suspended here silently drop flip-to-mute reports
arriving during USB resume or remote wakeup?

usbhid restarts interrupt transfers before invoking the driver's resume
callback:

drivers/hid/usbhid/hid-core.c:hid_resume_common() {
	...
	hid_restart_io(hid);
	if (driver_suspended)
		status =3D hid_driver_resume(hid);
	...
}

A muted report that wakes an autosuspended dongle or arrives in that window
is discarded because drvdata->suspended is still true, and hyperx_resume()
never replays it; since drvdata->muted remains false, the next unmute report
is also suppressed as a duplicate.

Separately, hyperx_suspend() unconditionally clears drvdata->mute_pending a=
nd
cancels mute_work even on runtime autosuspend (PMSG_IS_AUTO(message)),
dropping an in-flight 700 ms mute debounce instead of returning -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-hid-hyperx=
-stinger-v1-0-f8a97dee9508@proton.me?part=3D3
