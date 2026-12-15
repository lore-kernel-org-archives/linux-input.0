Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304073;
	b=cTZgOS484NaPvPxW2DPgqDwwnojKwmCHLubk5757HXgVRrHQ/kLDrhZO4eShddtADF0p
	 eWSGQLUD3NPNmjwhFQvySD3c+gSUnHrOdeAMszxTxq0zMAt9G55IjF5ei853mCgvUYAl3
	 hHli+f5Npe9K+7P3/3zn/q8mNEuu9cFOUN18XBwdxYIerjO3PtB4/gBOQLlxRiRNdhCxL
	 qzhCmg3jpxo1sumqz7Aqz0fCfobkm8/wNNeq8ohwQ85CIIMQuplrRPLCEYxVG1wVXvRtL
	 eKj8wkmVTgBl67DU5Gfo2ERQaITXNuRyZkgWaq6j928wwx41HqKAkflFosNMWXAXlqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dqeSskyIXqYLy/ZarmD0FznDcGqVbix18/4ZWdwi5X0=;
	b=p9YArjuA7HIstXt0rMWpGh0k/j5M064lA3OQOiHOhA2EL4zMcxl/wIl4vJOmCKORrdtl
	 AqTiBvC8O7TcdqSep4M3x8+lVSZcdvbFN15ACTu6hRKcug613gK37N/WlaFUB4Jvydgaf
	 s9MzwUIgJ493q1sLcUiCpEZ0R8HO9OJG+d7/J8N8lgGtGAiRHmLE7IwgqU4S+Jn11bgaD
	 kkXqihvLdRYYC+sSYmrdQdt3WsuoQlJU5/A93M6MJbDceSssiMvVnelnBgvJTvjZ3s4Qs
	 57BRzknK76v/eH9fChdPwh/QaBDSj7Iw69Dbr2Js+EbaOtiOtiVxplamEU+dox/gKlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQfn3JDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B02606A322
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQfn3JDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9338D1F01567;
	Tue, 15 Dec 2026 03:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304073;
	bh=dqeSskyIXqYLy/ZarmD0FznDcGqVbix18/4ZWdwi5X0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FQfn3JDAHtmd7G0ZK0rnmuF13PPfVdGyEFsgEBRsRsDIsO5TNiijDeGB2tTuXX4bv
	 S8l7nlZesnpW8MeAF5u5sIbjmr9V2uRQoR23mNbYes5qIZTf2+V47G75Ydj87XVZG9
	 wvVur+aJDAjrGjaroM6+PvESOziOhKx10Y8EnmxB/H0fwM6qaQ9EWudN6jIkItwFjy
	 L9Kv8ojF7OK+ESKjXfI3PPQvfmwEzXcOQiosYEDtbiYH+mx/ANcKGzAc02+7nsdXrx
	 iN4amgwKbPKsZdcei7ouqSiINaxvPLmCuveFSbPq9rBNBHKIcc9FvzpBlOOVuwW2I0
	 PHjr4vMr0n2qg==
Message-ID: <sashiko-outbox-269901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 11/20] HID: asus: add support to force feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-12-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-12-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:07:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: asus: missing suspend quiesce and normal resume FF sync
- [Medium] HID: asus: UAF dereferencing drvdata->ally in
  hid_asus_ally_reset_resume()
- [Medium] HID: asus: ally_ff_work_fn() snapshots packet before
  hid_hw_power()
--

commit caa1178b19a247dd8a8b8cda36d79dc1efaa2964
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support to force feedback

This commit adds memless FF_RUMBLE force-feedback support for the ROG Ally
X gamepad interface using a workqueue to send vendor output reports, along
with probe, reset-resume, and teardown handling.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 3069a4e1f5c63..a9dc12a6412de 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> +static void ally_ff_work_fn(struct work_struct *work)
> +{
> +	struct ally_intf *intf =3D container_of(work, struct ally_intf, ff.work=
);
> +	struct ally_ff_report report;
> +	bool update =3D false;
> +	int ret;
> +
> +	scoped_guard(spinlock_irqsave, &intf->ff.lock) {
> +		if (!intf->ff.update)
> +			break;
> +
> +		report =3D intf->ff.packet;
> +		intf->ff.update =3D false;
> +		update =3D true;
> +	}
> +
> +	if (!update)
> +		return;
> +
> +	/* Output reports take no runtime PM reference: resume the device first=
. */
> +	ret =3D hid_hw_power(intf->hdev, PM_HINT_FULLON);
> +	if (ret < 0) {
> +		hid_err(intf->hdev, "Failed to send force-feedback: %d\n", ret);
> +		return;
> +	}
> +
> +	ret =3D ally_ff_output(intf->hdev, &report, sizeof(report));
> +
> +	hid_hw_power(intf->hdev, PM_HINT_NORMAL);

[Severity: Medium]
Can snapshotting intf->ff.packet before hid_hw_power(PM_HINT_FULLON) allow
a stale rumble report to override hid_asus_ally_reset_resume() and leave
the motors stuck on?

hid_asus_ally_reset_resume() clears intf->ff.update and calls
ally_ff_off(), but it cannot cancel a packet already copied onto the stack
in ally_ff_work_fn().  If a stop-rumble request arrives while
hid_hw_power() is resuming the device, reset-resume wipes out that newer
update as well:

CPU0 (kworker)                    CPU1
ally_ff_work_fn()
  lock(&intf->ff.lock)
  report =3D intf->ff.packet (on)
  intf->ff.update =3D false
  unlock(&intf->ff.lock)
  hid_hw_power(..., PM_HINT_FULLON)
                                  ally_ff_play() (stop: 0)
                                    intf->ff.packet =3D 0
                                    intf->ff.update =3D true
                                    schedule_work(&intf->ff.work)
    hid_asus_ally_reset_resume()
      intf->ff.update =3D false     <-- drops stop update
      ally_ff_off()
  ally_ff_output(&report)         <-- sends stale non-zero report

When the rescheduled work runs next, intf->ff.update is false so the stop
packet is never sent and the motors keep vibrating.  Acquiring
hid_hw_power(PM_HINT_FULLON) before taking intf->ff.lock to read
intf->ff.update and snapshot intf->ff.packet (dropping PM_HINT_NORMAL if
there is nothing to send) would close this race.

[ ... ]

> @@ -2635,6 +2792,23 @@ static int hid_asus_ally_reset_resume(struct hid_d=
evice *hdev, struct ally_intf
>  		return 0;
> =20
>  	ep =3D ally_get_endpoint_address(hdev);
> +	if (ep =3D=3D HID_ALLY_X_INTF_IN) {
> +		/*
> +		 * Drop a pending rumble update so the off report cannot race
> +		 * with it and leave the motors on across resume. No PM
> +		 * reference and no cancel_work_sync() here: reset-resume can
> +		 * run inside ff.work's own runtime PM get, and cancelling the
> +		 * work from there would deadlock.
> +		 */
> +		scoped_guard(spinlock_irqsave, &intf->ff.lock)
> +			intf->ff.update =3D false;

[Severity: Medium]
Can dereferencing intf->ff.lock here cause a use-after-free?

asus_reset_resume() loads drvdata->ally with rcu_access_pointer() and no
rcu_read_lock(), relying on a comment that hid_asus_ally_reset_resume()
never dereferences intf.  hid_driver_reset_resume() does not hold
device_lock(&hdev->dev) or hdev->driver_input_lock, so a concurrent HID
driver unbind can unpublish and free intf while reset-resume is running:

CPU0                              CPU1
asus_reset_resume()
  intf =3D rcu_access_pointer(...)
  hid_asus_ally_reset_resume()
                                  asus_remove()
                                    hid_asus_ally_terminate()
                                      rcu_assign_pointer(..., NULL)
                                    ally_free()
                                      kfree_rcu(intf, rcu)
                                  <RCU grace period completes>
    spin_lock_irqsave(
      &intf->ff.lock)             <-- use-after-free

The HID_ALLY_INTF_CFG_IN path below also dereferences intf when it
schedules &intf->resume_work after sleeping in
ally_gamepad_check_ready_locked().  Taking rcu_read_lock() around the
non-sleeping dereferences (re-reading drvdata->ally with rcu_dereference()
each time) would keep intf valid across the access.

> +
> +		ret =3D ally_ff_off(hdev);
> +		if (ret < 0)
> +			hid_warn(hdev, "Failed to disable force-feedback: %d\n", ret);
> +		return 0;
> +	}

[Severity: Medium]
Does force feedback stay active across suspend and non-reset resume?

asus_driver defines no .suspend callback, and input_dev_suspend() does not
stop EV_FF effects or ff-memless timers.  Because ally_ff_work_fn() drops
PM_HINT_NORMAL right after sending a long-running rumble packet, runtime
autosuspend or system suspend can leave the motors vibrating and allow an
unquiesced ally_ff_work_fn() to submit output reports while the USB
interface is suspending or suspended.

On non-reset resume, asus_resume() schedules ally_resume_work_fn(), which
also does not silence or reconcile force feedback on HID_ALLY_X_INTF_IN.
Adding a .suspend callback that quiesces intf->ff.work and silences the
motors (and re-enabling intf->ff.live on resume) would handle both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D11
