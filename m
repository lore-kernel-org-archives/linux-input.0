Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337976;
	b=uCOR6Glra+b0fkNxv8PwsV2CpFo624K0IOFp/HKov5WkOcO2Zt2uHOutW0acW+z+fn/3
	 zzPuNNuwoD5uqIHgoBtXDD6omHXJq6eH2yK8WTxL4e03Xr6sNOfCq2iIS0IHkhSgK+ztW
	 w6pbzbaU9+ONSZsZbZ8MTA6UydDz8d/ZRgi/YSTKyHJJmoskD7vQhensGfS4aYdAURm2E
	 Spze5NkvbCNnpvnqPWzY92nYqGD8zYlQGyydrNtXdk5V3DkGiQNgmCHxVqySpcarY1Lc6
	 /j14Z9JThBb192s4/lpgactwb+tcI8THQ4GlFiEVORrRFliw1gkf60cScVxiZDKjpTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LrXzWePQex9bMRtV+k5Wouf4Gf2nzSJG4UOaUMrHulA=;
	b=5TAYni9q3FXLhzCvzg9th2aa2nNneezEIb1PeNcj8rIOmsZDYINEpFg6u0mmu2AwGXyk
	 Li8dtfiOkttMbdjw+XnmUv5z/vfJ9eiWpsK9EGnFwFYzuy1I459vWBjUki/MXGe4TtJTo
	 sKL52hPGL2JNXyZOtVQ7jL/leOJtqXvGWKNSB9piSPE+GJptvmWECxcVj+/WajayjUjFf
	 mqI4BNlBWU5iMn4931Wr8J+ByFJrTi4D2CxBXmZnu+eoBUSu75Zi5btPvcm8fIO9ATVM2
	 kNo/nW0hvHgmRD5XCjlr14HYrRdjD7FYiXq2Hi5f8p03zyjUPkCn1yMCUtAvL4kTpyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrlBcugV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657AF606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 12:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrlBcugV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDAEB1F01564;
	Tue, 15 Dec 2026 12:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337976;
	bh=LrXzWePQex9bMRtV+k5Wouf4Gf2nzSJG4UOaUMrHulA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OrlBcugVfYhZ4AoeXHnZbwM3cf4zDkHYdQPKlDitqP4es1SxY0u7S5iISpRItce9C
	 7KJ7NGTl1PUBNTM7Dh3XCa7OlxLCwbXaOMh4s/04DV/lbUPrtoPmQLxbT6hO07BKFc
	 Y+GmauhDQwQeggJ7Nyd69PyIn9NjCsqcfoCe6bNPqqMx83fnmbfeMORkX3R4/Q0cuc
	 JxmN9R5S4PW+gyTVlOepEi7PpUiWlTe+1zONfMEYZABi1iNlW+lp2Vdydy6ynFyBkV
	 juivnlzIOOzM5lnIAknsdOsriitNRQWoHCrKzWo2/jPgCO6JHiqSZ5F8n9+KLJQAC6
	 qPNTGgOMQ4uNg==
Message-ID: <sashiko-outbox-270596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] HID: hyperx: add battery reporting for Cloud
 Stinger Core Wireless + 7.1
Reply-To: sashiko-reviews@lists.linux.dev
To: Veltos-Core <veltoscore@proton.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215-hid-hyperx-stinger-v2-3-71c37bbd1e09@proton.me>
References: <20261215-hid-hyperx-stinger-v2-0-71c37bbd1e09@proton.me>
 <20261215-hid-hyperx-stinger-v2-3-71c37bbd1e09@proton.me>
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
Date: Tue, 15 Dec 2026 12:32:55 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: hyperx: hyperx_stinger_raw_event() drops power state
  while suspended
- [Medium] HID: hyperx: hyperx_stinger_battery_work() aborts discovery
  on transient error
- [Medium] HID: hyperx: mute report during hyperx_suspend() races with
  mute_pending
- [Medium] HID: hyperx: autosuspend cancels disconnect retry and keeps
  stale miss_count
- [Low] HID: hyperx: 0 mV reading yields 0% CRITICAL despite VOLTAGE_NOW
  -ENODATA
--

commit ab1cddca43da53c0a23474a39e9d90c3910e16a5
Author: Veltos-Core <veltoscore@proton.me>

HID: hyperx: add battery reporting for Cloud Stinger Core Wireless + 7.1

This commit adds power_supply battery reporting for the Kingston HyperX
Cloud Stinger Core Wireless + 7.1 headset by polling vendor feature report
0xff while connected, along with CONFIG_PM suspend and resume callbacks.

> diff --git a/drivers/hid/hid-hyperx.c b/drivers/hid/hid-hyperx.c
> index 57732507d3f78..7d9d56bca99bb 100644
> --- a/drivers/hid/hid-hyperx.c
> +++ b/drivers/hid/hid-hyperx.c

[ ... ]

> @@ -95,6 +182,282 @@ static void hyperx_emit_micmute(struct hyperx_drvdat=
a *drvdata, bool muted)

[ ... ]

> +	if (buf[1] =3D=3D HYPERX_STINGER_RESP_BATTERY_LEN &&
> +	    buf[2] =3D=3D HYPERX_STINGER_RESP_MARKER_2 &&
> +	    buf[3] =3D=3D HYPERX_STINGER_RESP_MARKER_3 &&
> +	    buf[4] =3D=3D HYPERX_STINGER_RESP_BATTERY) {
> +		bool charging;
> +
> +		new_connected =3D true;
> +		new_status =3D buf[9];
> +		new_mv =3D get_unaligned_le16(&buf[11]);
> +		charging =3D (new_status =3D=3D HYPERX_STINGER_CHG_CHARGING ||
> +			    new_status =3D=3D HYPERX_STINGER_CHG_FULL);
> +		if (new_status =3D=3D HYPERX_STINGER_CHG_FULL)
> +			new_cap =3D 100;
> +		else
> +			new_cap =3D hyperx_stinger_mv_to_capacity(new_mv,
> +								charging);

[Severity: Low]
Should a 0 mV reading with a non-full charge status be treated as invalid
here?

hyperx_battery_get_property() already returns -ENODATA for
POWER_SUPPLY_PROP_VOLTAGE_NOW when voltage_mv is 0, but
hyperx_stinger_battery_work() passes new_mv =3D=3D 0 into
hyperx_stinger_mv_to_capacity(), clamps it to 0%, and still sets
drvdata->battery_valid =3D true.  Userspace then sees -ENODATA for
voltage_now alongside a 0% capacity reading from the same sample.

[ ... ]

> +out_resched:
> +	spin_lock_irqsave(&drvdata->lock, flags);
> +	if (!drvdata->removed && !drvdata->suspended &&
> +	    drvdata->battery && drvdata->connected &&
> +	    gen =3D=3D drvdata->power_gen)
> +		schedule_delayed_work(&drvdata->battery_work, poll_delay);
> +	spin_unlock_irqrestore(&drvdata->lock, flags);

[Severity: Medium]
Can a single transient error during probe or resume leave an already
powered-on headset permanently disconnected?

hyperx_probe() and hyperx_resume() schedule battery_work while
drvdata->connected is still false to discover an already active headset.
If that poll hits a transient non-ENODEV hid_hw_raw_request() error and
jumps to out_resched, the drvdata->connected check skips rescheduling, so
the headset stays offline with no battery reporting until it is
power-cycled or the system suspends and resumes again.  Adding a bounded
retry on the discovery path would handle transient errors without polling
indefinitely when the dongle returns HYPERX_STINGER_RESP_NO_REPLY.

[ ... ]

> @@ -207,19 +579,28 @@ static int hyperx_stinger_raw_event(struct hyperx_d=
rvdata *drvdata,
>  			return 0;
> =20
>  		spin_lock_irqsave(&drvdata->lock, flags);
> -		if (drvdata->removed) {
> -			spin_unlock_irqrestore(&drvdata->lock, flags);
> -			return 0;
> -		}
> +		drvdata->power_gen++;
> +		drvdata->miss_count =3D 0;
>  		if (!new_connected) {
>  			drvdata->mute_pending =3D false;
>  			cancel_delayed_work(&drvdata->mute_work);
> +			drvdata->battery_valid =3D false;
> +			cancel_delayed_work(&drvdata->battery_work);
> +		}
> +		if (drvdata->removed || drvdata->suspended) {
> +			spin_unlock_irqrestore(&drvdata->lock, flags);
> +			return 0;
>  		}
>  		if (drvdata->connected !=3D new_connected) {
>  			drvdata->connected =3D new_connected;
>  			hyperx_set_wireless_status(drvdata->hdev,
>  						   new_connected);
> +			if (drvdata->battery)
> +				power_supply_changed(drvdata->battery);
>  		}
> +		if (drvdata->battery && new_connected)
> +			mod_delayed_work(system_percpu_wq,
> +					 &drvdata->battery_work, wake_delay);
>  		spin_unlock_irqrestore(&drvdata->lock, flags);
>  	}

[Severity: Medium]
Does returning early on drvdata->suspended drop power transitions and leave
drvdata->connected out of sync with drvdata->battery_valid?

usbhid calls hid_restart_io() in hid_resume_common() before
hid_driver_resume() (and calls hid_driver_suspend() before hid_cease_io()
in hid_suspend()), so a remote-wakeup power report routinely arrives while
drvdata->suspended is true.  On HYPERX_STINGER_POWER_OFF, this clears
drvdata->battery_valid and returns early without updating
drvdata->connected or notifying USB wireless status and power_supply,
leaving POWER_SUPPLY_PROP_ONLINE at 1 while capacity and voltage_now return
-ENODATA.

If hyperx_battery_register() failed and drvdata->battery is NULL,
hyperx_resume() never schedules battery_work, so the stale connection state
persists until another power event arrives.  Updating connection state
whenever !drvdata->removed and only guarding work scheduling on
!drvdata->suspended would avoid dropping these transitions.

[ ... ]

> @@ -291,6 +689,61 @@ static void hyperx_remove(struct hid_device *hdev)
>  	hid_hw_stop(hdev);
>  }
> =20
> +#ifdef CONFIG_PM
> +static int hyperx_suspend(struct hid_device *hdev, pm_message_t message)
> +{
> +	struct hyperx_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	unsigned long flags;
> +
> +	if (drvdata->type =3D=3D HYPERX_STINGER_CORE_WL) {
> +		spin_lock_irqsave(&drvdata->lock, flags);
> +		if (PMSG_IS_AUTO(message) && drvdata->mute_pending) {
> +			spin_unlock_irqrestore(&drvdata->lock, flags);
> +			return -EBUSY;
> +		}
> +		drvdata->suspended =3D true;
> +		drvdata->mute_pending =3D false;
> +		spin_unlock_irqrestore(&drvdata->lock, flags);
> +
> +		cancel_delayed_work_sync(&drvdata->mute_work);
> +		cancel_delayed_work_sync(&drvdata->battery_work);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can a mute report arriving during hyperx_suspend() race with mute_pending?

hid_suspend() calls hyperx_suspend() before hid_cease_io() stops the
interrupt IN URB, leaving a window that can exceed 100 ms while
cancel_delayed_work_sync(&drvdata->battery_work) waits on an in-flight
poll:

CPU0 (suspend)                  CPU1 (hid_irq_in)
hid_suspend()
  hyperx_suspend()
    lock(&drvdata->lock)
    suspended =3D true
    mute_pending =3D false
    unlock(&drvdata->lock)
    cancel_delayed_work_sync()
                                hyperx_stinger_raw_event()
                                  lock(&drvdata->lock)
                                  mute_pending =3D true  <-- re-armed
                                  /* suspended: work not queued */
                                  unlock(&drvdata->lock)
  hid_cease_io()

On runtime autosuspend, hyperx_suspend() still returns 0 and the device
suspends with mute_pending stalled until an unrelated wake.  On system
suspend, a pre-shutdown mute report re-arms mute_pending and causes
hyperx_resume() to schedule mute_work with delay 0, emitting a spurious
KEY_MICMUTE on resume.

> +static int hyperx_resume(struct hid_device *hdev)
> +{
> +	struct hyperx_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	unsigned long wake_delay =3D
> +		msecs_to_jiffies(HYPERX_STINGER_WAKE_DELAY_MS);
> +	unsigned long flags;
> +
> +	if (drvdata->type =3D=3D HYPERX_STINGER_CORE_WL) {
> +		spin_lock_irqsave(&drvdata->lock, flags);
> +		drvdata->suspended =3D false;
> +		if (!drvdata->removed) {
> +			if (drvdata->mute_pending) {
> +				unsigned long delay =3D
> +					time_before(jiffies,
> +						    drvdata->mute_deadline) ?
> +					drvdata->mute_deadline - jiffies : 0;
> +
> +				mod_delayed_work(system_percpu_wq,
> +						 &drvdata->mute_work, delay);
> +			}
> +			if (drvdata->battery)
> +				mod_delayed_work(system_percpu_wq,
> +						 &drvdata->battery_work,
> +						 wake_delay);
> +		}
> +		spin_unlock_irqrestore(&drvdata->lock, flags);
> +	}
> +
> +	return 0;
> +}
> +#endif

[Severity: Medium]
Can USB runtime autosuspend cancel the post-resume disconnect retry and
leave drvdata->miss_count stale?

On resume, usb_resume_both() marks the device busy at T =3D 0, and
hyperx_resume() schedules battery_work for 1000 ms later.  Because
usbhid_set_raw_report() and usbhid_get_raw_report() call usb_control_msg()
without refreshing usb_mark_last_busy(), the default 2 s USB autosuspend
timer keeps ticking.  If the headset powered off during suspend, the poll
at ~1100 ms sees HYPERX_STINGER_RESP_NO_REPLY, sets miss_count =3D 1, and
schedules the confirmation retry for 2000 ms later, past the 2 s
autosuspend deadline.

At T =3D 2000 ms, hyperx_suspend() only rejects PMSG_IS_AUTO() when
drvdata->mute_pending is set, so it cancels battery_work and allows
autosuspend to complete with drvdata->connected still true and
POWER_SUPPLY_PROP_ONLINE stuck at 1.  In addition, neither hyperx_suspend()
nor hyperx_resume() resets drvdata->miss_count, so the stale count of 1
survives across suspend and defeats the 2-miss retry hysteresis on the next
resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hid-hyperx=
-stinger-v2-0-71c37bbd1e09@proton.me?part=3D3
