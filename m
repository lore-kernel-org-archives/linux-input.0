Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893004;
	b=xRZQ1cwVxSErd8zJgiZLAJ3CRgE54NEWtledTqljytcKzoNfzqWtd8yjBJKKvCckpaov
	 TSYqkefRWMJA/OIjUo2l3zaUWvu/s/Xfr/gZpFjtbM50CznCSS+2ktNl5ugDLdUN/QFxI
	 9tw43V6jojctL2iz5BiaMi65CA8k+akcNrCAlhjUDjm1liunK31V8K8fV6rOSmv7dOWXb
	 KlEBze7WRUAtV13igaHK30mud4csAmldEJULGNQaYsz06BlDiLtPyLJ2Mq+A+eTABpoEP
	 t48+j/ScBski1q1RpblGmoW1FPjQZKoyQ6sou6BsiLDCYjUrHfeXHmiCprt6xxM9fqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qPxK+TxLyPyP3T89mOeCEV11Ifey1i3MCiafCZLE6SQ=;
	b=gaR33OyGuFYn18bJ4D57QW4bAs2YORQZqxoJYj5ELDPfYsryj9QkOmu1UFbXY+4KVl2N
	 aOZCdbjpnRvq+DgAGLw1ATb+zyzHZ2iOaBNmi4JyHLAuogfIRBlOH0i9J3x9q9wUCrCTQ
	 2VN1WcErNzQ36Ec+NECtHIOJi6hhTmNrEGz67X4TBbOfAW+SeSbTsLg9H+G4XtGAcjIel
	 eRJYQif9vWqiSF/o4Vxc0TweodWQhLFTd++Z+KJPQwWZqzNWGBp6fd5zQSR4VdzRgBuOq
	 LCaPIsZ8lmRrQRqPq2n5SVoUtCMtOkI6hO0N1JwdzpFHhkvhkFI92FROBruMFgUISNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9PPn+0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBDB606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 12:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9PPn+0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 356CC1F000C4;
	Sat,  2 Jan 2027 12:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798893004;
	bh=qPxK+TxLyPyP3T89mOeCEV11Ifey1i3MCiafCZLE6SQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G9PPn+0qbSoCp0PXFlQSGrOlnNVpAPTERhveuGNjWCLAwzyNfHCV/SQjRflOTv253
	 GAJAmXX6nxeAJHqp5GlEOjFZMjtISQwkajRSBudhM3Iwsgo4pJn8M7aHUXxtm5uBJO
	 ThPzSCkC4hfWMwMkFruwjxSCCSHMajbsIBfmIwTy/ciXxfkTihk8d9x6ZtQg0FA8Bb
	 bngfAcdP3ZxyP2bY8y1Z6STfcW8rdNAU6bpmVF6C5Dwqa1GPnaz90xTi+COqhCHGhE
	 xlFFJ/WsbwQGEp3ivIYhoGeJWplgODF3Aa3eFAih4uchIiv5QCbOseh5wTAya6rJnQ
	 6ot/ydUluET9Q==
Message-ID: <sashiko-outbox-295408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] iio: hid-sensor-trigger: Re-power runtime-active
 sensors on system resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pedro Francisco" <pedrogfrancisco@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <eae37aed-e151-40b0-82bd-debbfa142489@gmail.com>
References: <eae37aed-e151-40b0-82bd-debbfa142489@gmail.com>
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
Date: Sat, 02 Jan 2027 12:30:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iio: hid-sensor-trigger: lockless RPM status and data_ready
  TOCTOU race
- [Medium] iio: hid-sensor-trigger: async resume leaves RPM_ACTIVE
  sensor powered off
- [Low] iio: hid-sensor-trigger: missing Fixes trailer for commit
  ad7532cefd11
--

commit 39611fb12426891601a62da91858be1ea74b563c
Author: Pedro Francisco <pedrogfrancisco@gmail.com>

> iio: hid-sensor-trigger: Re-power runtime-active sensors on system resume
>
> When a HID sensor's runtime PM status is RPM_ACTIVE at system suspend
> (for example because userspace holds power/control=3D"on" or system sleep
> occurs within the 3-second autosuspend window after a raw read),
> hid_sensor_suspend() calls _hid_sensor_power_state(attrb, false). This
> decrements data_ready to 0, closes the sensor hub device, and puts the
> sensor into D4_POWER_OFF / NO_EVENTS, while dev->power.runtime_status
> remains RPM_ACTIVE.
>
> On system resume, hid_sensor_resume() schedules
> hid_sensor_set_power_work(), which only calls
> _hid_sensor_power_state(attrb, true) when user_requested_state is
> non-zero (i.e. a triggered buffer is active). When user_requested_state
> is 0, the sensor stays powered off even though the PM core still
> considers it RPM_ACTIVE:
>
> - Subsequent pm_runtime_resume_and_get() calls return 0 immediately
>   without invoking hid_sensor_runtime_resume().
> - If power/control=3D"on" (preventing autosuspend from ever running),
>   the sensor remains permanently powered off / frozen until userspace
>   cycles power/control to "auto", waits for autosuspend, and re-enables
>   it (or reloads the driver).
> - Even with power/control=3D"auto", if system sleep occurred inside the
>   3-second autosuspend window, reads return stale/frozen data until the
>   autosuspend timer finally expires and transitions runtime_status to
>   RPM_SUSPENDED.
>
> Re-power the sensor in hid_sensor_set_power_work() when runtime PM is
> enabled and its runtime status is not suspended, guarded by
> !atomic_read(&attrb->data_ready) to avoid double-opening if a runtime
> suspend/resume cycle already ran before the work item executed.
>
> Signed-off-by: Pedro Francisco <pedrogfrancisco@gmail.com>

[Severity: Low]
This fixes a bug introduced when the user_requested_state guard was added
to hid_sensor_set_power_work().  Should this include:

  Fixes: ad7532cefd11 ("iio: hid-sensor-trigger: Don't touch sensors unless=
 user space requests")

> diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/driver=
s/iio/common/hid-sensors/hid-sensor-trigger.c
> index 4709f74381a73..305c370b55478 100644
> --- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> +++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> @@ -225,7 +225,10 @@ static void hid_sensor_set_power_work(struct work_st=
ruct *work)
>  	if (attrb->latency_ms > 0)
>  		hid_sensor_set_report_latency(attrb, attrb->latency_ms);
> =20
> -	if (atomic_read(&attrb->user_requested_state))
> +	if ((atomic_read(&attrb->user_requested_state) ||
> +	     (atomic_read(&attrb->runtime_pm_enable) &&
> +	      !pm_runtime_status_suspended(&attrb->pdev->dev))) &&
> +	    !atomic_read(&attrb->data_ready))
>  		_hid_sensor_power_state(attrb, true);
>  }
> =20

[Severity: High]
Can this lockless check of pm_runtime_status_suspended() and data_ready
race with runtime PM transitions and leak data_ready and
sensor_hub_data.ref_cnt?

After device_complete() drops the system-PM prepare reference, runtime
autosuspend can run concurrently with hid_sensor_set_power_work().
pm_runtime_status_suspended() is only valid under dev->power.lock or when
runtime PM cannot change, and returns false for transitional states such
as RPM_SUSPENDING:

CPU0 (pm_wq)                        CPU1 (system_wq)
rpm_suspend()
  status =3D RPM_SUSPENDING
  hid_sensor_suspend()
    _hid_sensor_power_state(false)  hid_sensor_set_power_work()
      data_ready is 0 -> return 0     !pm_runtime_status_suspended()
  status =3D RPM_SUSPENDED              !atomic_read(&data_ready)
                                      _hid_sensor_power_state(true)
                                        sensor_hub_device_open()
                                        atomic_inc(&data_ready) <-- desync

The sensor ends up powered on while runtime PM considers it RPM_SUSPENDED.
The next raw read runs hid_sensor_runtime_resume(), raising data_ready and
sensor_hub_data.ref_cnt to 2.  Later runtime suspends decrement each only
once, leaking +1 so hid_hw_close() is never called when idle.

Taking a runtime PM reference with pm_runtime_get_if_active() (or moving
to pm_runtime_force_suspend() / pm_runtime_force_resume()) and serializing
_hid_sensor_power_state() would close this race.

[Severity: Medium]
Does deferring re-powering to hid_sensor_set_power_work() still leave
RPM_ACTIVE sensors powered off for callers right after system resume?

hid_sensor_resume() schedules attrb->work and returns immediately while
the hardware is still in D4_POWER_OFF with runtime_status RPM_ACTIVE.  A
raw read like accel_3d_read_raw() then sees pm_runtime_resume_and_get()
return 0 without flushing attrb->work.

sensor_hub_input_attr_get_raw_value() then reads from a powered-off or
unsettled sensor, returning stale data or timing out after 5 seconds and
returning 0.

This also wakes idle power/control=3D"auto" sensors that suspended within
the 3-second autosuspend window, only for autosuspend to power them back
down.  Using pm_runtime_force_suspend() and pm_runtime_force_resume()
would suspend idle devices cleanly and resume active ones before thaw.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/eae37aed-e151-40b0-=
82bd-debbfa142489@gmail.com?part=3D1
