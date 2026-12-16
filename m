Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393621;
	b=hfpFlixAJWj3OUNsnoCanqh4DNieDBps6Yk6cp58SF+iXewpVG1tqWyE2Hfn1k/t1xVm
	 3ExhsReq9Y8DneA64qk9HhSexbrI6/hHD4mzcG3cF/MwyHuYn/iPYAqg8IBRi7XbsQX6S
	 gNMMQWTjwIzkJQebivU4VP4BXGklmFTtENjJH3SCIcFArOrt0DsKLEXT8VKTlyOkrPa2O
	 +UvjJ/A5lVKoIF1av2GyOcNYb6n6nnn8t8zbq0mw0jt98TjlOWbnKu0ADOfktAYiM39D6
	 bKgtxdCw2LWLH7O+thiX3kaJcxuC7x4cB1lkPPCrqX2O1+z/wX+JIJIItQ1iHJmqRMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A851dF7WrlUt8KM8tbwOWAuQjJmL4l+0Ag1BzMewykQ=;
	b=0AYMXl+x8K1B418QHPzq2dAAsH+6TvN4oy4bsvPyGPqrdDzkt3g2ywUcUe33uXN3ICBd
	 DyVlXz6SYY7MjfTXvZXaO8u7te1pvy0MVNUtUfq5G2Miaaue8GaVLhF52I8rrNr1o7xRc
	 CZHwQdFSYij4IrvvuzZJYnNTnGs6r/PQ81H9bw0jRld28EHftyF24VZ1JszBzKBFBwTuU
	 c/cNlVvOjs47BlxBxFJ+kGysm8r5KRIiLuqM3GAZYtFbzogDYDrMAqFSGf9jTKDdDVhTs
	 xqeVWBHjYhniQQTYU+1RWYMQ2Gg+gwFnMnkaEJjcYulUsR5f+NyL/hupCovisxQodVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9oeUJdz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2CD606A338
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 04:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9oeUJdz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802D71F01562;
	Wed, 16 Dec 2026 04:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393621;
	bh=A851dF7WrlUt8KM8tbwOWAuQjJmL4l+0Ag1BzMewykQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I9oeUJdzdHXRJ0qM8EPO4BFmbhc3ANB14PRfe3oVwjuid6W3UsiZtfE7znLKuMFvh
	 UOgELXblTKKxdB2fYG3TmaC4EMrXNXo2WR84SbOHHxfpTpNG2pN4dPYI3aX530TqGt
	 v3Dqt8s+dvcJ+/jL7cukWk1oXFJ281Gybs6ZyBHlpRoYqp+O/OTEAiNBCrv9g3NFpn
	 wlBePXK2VTD9+JT8zZm3qvM3Jfz4i5f423zp2u0T813SIy64jIGqYV46rA/xZ4E8ql
	 VFdwK4A37bhnhpJrJTVT0PXKMPTOwGSMwMD0vW1Z7kD0mNwYqmo19s7v5dvGRWfTty
	 oWDm02N53Z9ew==
Message-ID: <sashiko-outbox-272024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] HID: hyperx: add battery reporting for Cloud
 Stinger Core Wireless + 7.1
Reply-To: sashiko-reviews@lists.linux.dev
To: Veltos-Core <veltoscore@proton.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216-hid-hyperx-stinger-v3-3-bcf874e06a1d@proton.me>
References: <20261216-hid-hyperx-stinger-v3-0-bcf874e06a1d@proton.me>
 <20261216-hid-hyperx-stinger-v3-3-bcf874e06a1d@proton.me>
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
Date: Wed, 16 Dec 2026 04:00:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: hyperx: exhausted discovery_retries blocks runtime
  autosuspend
- [Medium] HID: hyperx: raw_event race after hyperx_suspend() stalls PM
  state
- [Low] HID: hyperx: stale miss_count and 60s poll_delay on retry error
- [Low] HID: hyperx: autosuspend abort drops initial battery discovery
  work
--

commit ef22f8d457e5e30f6286b5e0a884f66e14147278
Author: Veltos-Core <veltoscore@proton.me>

HID: hyperx: add battery reporting for Cloud Stinger Core Wireless + 7.1

This commit registers a power_supply battery device for the Kingston HyperX
Cloud Stinger Core Wireless + 7.1 headset, polling battery state via HID
feature reports and adding PM suspend/resume callbacks to manage the polling
and debounce workqueues.

> diff --git a/drivers/hid/hid-hyperx.c b/drivers/hid/hid-hyperx.c
> index 57732507d3f78..ad45c70a78846 100644
> --- a/drivers/hid/hid-hyperx.c
> +++ b/drivers/hid/hid-hyperx.c

[ ... ]

> +out_resched:
> +	spin_lock_irqsave(&drvdata->lock, flags);
> +	if (!drvdata->removed && !drvdata->suspended &&
> +	    drvdata->battery && gen =3D=3D drvdata->power_gen) {
> +		if (drvdata->connected)
> +			schedule_delayed_work(&drvdata->battery_work,
> +					      poll_delay);

[Severity: Low]
Can this leave drvdata->miss_count non-zero across a full 60-second
poll_delay?

When a NO_REPLY increments miss_count to 1 and schedules a 2-second retry, a
transient non-ENODEV error on that retry jumps here and reschedules with
poll_delay without clearing miss_count.  That causes hyperx_suspend() to
reject USB runtime autosuspend with -EBUSY for 60 seconds, delays disconnect
confirmation, and lets a single isolated NO_REPLY a minute later falsely ma=
rk
the headset disconnected.

Similarly, if drvdata->connected is true while battery_valid is still false,
falling back to poll_delay delays the first valid battery reading by 60
seconds.

> +		else if (drvdata->discovery_retries++ <
> +			 HYPERX_STINGER_DISCOVERY_TRIES)
> +			schedule_delayed_work(&drvdata->battery_work,
> +					      retry_delay);
> +	}

[Severity: Medium]
Does this leave drvdata->discovery_retries non-zero once retries are
exhausted, permanently blocking runtime autosuspend?

On the third consecutive failure while disconnected, the comparison against
HYPERX_STINGER_DISCOVERY_TRIES (2) is false so battery_work is not
rescheduled, yet the post-increment still sets discovery_retries to 3.  With
no work left to clear it, every subsequent hyperx_suspend(hdev,
PMSG_AUTO_SUSPEND) returns -EBUSY on the discovery_retries check, and
usb_runtime_suspend() keeps calling usb_mark_last_busy() and retrying
autosuspend indefinitely until an asynchronous Report ID 0x64 power event or
a system suspend occurs.

Incrementing discovery_retries only when scheduling a retry and resetting it
to 0 when retries are exhausted would avoid the stale counter.

[ ... ]

> +		cancel_delayed_work_sync(&drvdata->mute_work);
> +		cancel_delayed_work_sync(&drvdata->battery_work);
> +
> +		spin_lock_irqsave(&drvdata->lock, flags);
> +		if (PMSG_IS_AUTO(message) &&
> +		    (drvdata->mute_pending || drvdata->power_notify_pending)) {
> +			unsigned long delay =3D
> +				(drvdata->power_notify_pending &&
> +				 drvdata->connected) ? wake_delay : poll_delay;
> +
> +			hyperx_stinger_resume_locked(drvdata, delay, false);
> +			spin_unlock_irqrestore(&drvdata->lock, flags);
> +			return -EBUSY;
> +		}

[Severity: Low]
Can aborting runtime autosuspend here permanently drop the initial battery
discovery poll?

If runtime autosuspend runs after probe or resume while the initial discove=
ry
battery_work is pending or executing (with connected false and
discovery_retries 0), cancel_delayed_work_sync() stops it.  If a muted Repo=
rt
ID 0x65 arrives while that wait blocks, this branch calls
hyperx_stinger_resume_locked() with force_battery false and returns -EBUSY.
Because force_battery, connected, and discovery_retries are all false/0,
battery_work is not rescheduled, and usbhid's hid_suspend() does not call
hyperx_resume() after a failed driver suspend, leaving an already-on headset
reported as disconnected until a power cycle or system suspend.

If drvdata->connected is already true while battery_valid is still false,
this abort path also selects poll_delay instead of wake_delay or retry_dela=
y,
delaying the first valid battery reading by 60 seconds.

> +		if (!PMSG_IS_AUTO(message))
> +			drvdata->mute_pending =3D false;
> +		spin_unlock_irqrestore(&drvdata->lock, flags);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can a report arriving between hyperx_suspend() returning 0 and usbhid
stopping the interrupt IN URB stall deferred PM notifications or leak a sta=
le
mute event across system suspend?

CPU0                                  <softirq / hid_irq_in>
hid_suspend()
  hid_driver_suspend()
    hyperx_suspend()
      drvdata->suspended =3D true
      cancel_delayed_work_sync(...)
      return 0
                                      hyperx_stinger_raw_event()
                                        sees drvdata->suspended =3D=3D true
                                        drvdata->power_notify_pending =3D t=
rue
                                          <-- no notify, no resume
  hid_cease_io()

In drivers/hid/usbhid/hid-core.c, hid_suspend() calls hid_driver_suspend()
(and usbhid_wait_io() on system suspend) before hid_cease_io() kills
usbhid->urbin, so hid_irq_in() can still invoke hyperx_stinger_raw_event()
after hyperx_suspend() returns 0.

On runtime autosuspend, a Report ID 0x64 or 0x65 arriving in that window
latches power_notify_pending or mute_pending without sending notifications,
scheduling work, or requesting a runtime resume.  Vendor reports do not set
HID_KEYS_PRESSED, so the dongle finishes autosuspending with wireless_statu=
s,
power_supply updates, or KEY_MICMUTE stalled indefinitely.

On system suspend, a muted Report ID 0x65 (including the firmware's spurious
pre-shutdown mute) arriving in that same window re-sets mute_pending after
hyperx_suspend() cleared it, causing hyperx_resume() to schedule mute_work
with delay 0 and emit a stale KEY_MICMUTE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-hid-hyperx=
-stinger-v3-0-bcf874e06a1d@proton.me?part=3D3
