Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969174;
	b=mjK+zBdh/ycoIM4Onu/M6dDas8/WJMwj/OrNME+G8hnpLuFiPTKQduKchidxu+SZ/sxX
	 awqxrFMfJkNkCOX9HbH7Heo0fSFcJBpi3KHl5XSRxsB0o5pZ5OK379wgybBhq2AlzW+Pl
	 4e0mskkibEcLKtm2YOTukPUCrXT5cmlTntCS6T1r/OClryepipBQ9MaWJ5hQd4X1lQmKF
	 dnn2KMJdZZhFO+7WotF1jJ4of4QbOgv7mIdseYJL833xLG/+56pRij309ywIAam+9V+cN
	 f6ABP9PwJWqARFgVpE0XXRw9cpt67edZEaKsE9fkb0kCZRYwqrG8bA2/EtM8wgvj4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969174;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ECzI8xFcZ6Keom3iJp6GzoPPKU/h2aLnHGncDsMmVRs=;
	b=DGMOw0UIXS4vZxRXGrqZsNGvZv73RiZJwreMuxYmYvv9xhjfefbqZXZiOmYZSHtRd8Jp
	 66fm9paAH469m5sjqc3roEYerjeM5pQWg1HAkhXwBRgKkd3EhH69GBDhnyDl6bzeF11w9
	 cgHmxbJMmQu3B+QoaBDwaKvTQv59+0UlQ36iSLfGpJOCTcUSViuIzKdZTXKCKQxUw3Po3
	 KVyUL4cfGMAMlWQK/YUYZrvgI59sQhrk9m+AeI1eMHJUqPMEclQqbTVNTRWsapLInI+eb
	 uauot5cXp2jhx2Q++jmsZ6xcIdGnF1WZWIf+R3f+onZKkL//DTPYPT4OxuZLP5npxSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVsxJOkc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3766B606A31A;
	Tue, 22 Dec 2026 19:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVsxJOkc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97C0A1F000D9;
	Tue, 22 Dec 2026 19:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969173;
	bh=ECzI8xFcZ6Keom3iJp6GzoPPKU/h2aLnHGncDsMmVRs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OVsxJOkcqgVEicCUQiEFhlsIYOVDW57fOMr3kEtqJtaALldGRpECOpVGSqbWQmaFW
	 xmCexE+S4qoYZAPN9lMdGWu0W0PlTO/WJ0oY39UxtAn3k2sMvhZuico3dfciZS2opF
	 tQg2PjeX7pz5tP8t2YKI9SI+XBK5PLTOqajRDzomAMGpVxpH47bA5MNHD0Q3ECBXu5
	 pryRSSIMkcTsdN5VCZOB9u2hjNFJkqyKRLyQxzxa7/bPo8LSM4VVaIzLPDRBrtuANi
	 8MktDJI8wRVGEO6KR5Nimy8v3V2WAFgDG+Lxyim5YJYABZKcUeYMwvICiiPrVmaaze
	 z9SuJdR/lsGZA==
Message-ID: <sashiko-outbox-284900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/20] HID: bpf: keep the kfuncs away from a stopped
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-8-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-8-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 19:52:53 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] HID: bpf: AB-BA deadlock between driver_input_lock and bpf.srcu
  on unbind
- [Medium] HID: bpf: early return in hid_bpf_stop_device() skips
  synchronize_srcu() on race
- [Medium] HID: bpf: missing release/acquire ordering on
  hdev->bpf.started
- [Medium] HID: bpf: redundant synchronize_srcu() in
  hid_bpf_stop_device() stalls teardown
- [Medium] HID: bpf: hid_bpf_start_device() runs after hid_connect()
  causing -ENODEV
- [Low] HID: bpf: inaccurate Fixes trailer citing ebc0d8093e8c instead
  of 91a7f802d185
--

commit d2f44e1f04f982242348bc57b73f834c266e2852
Author: Benjamin Tissoires <bentiss@kernel.org>

> HID: bpf: keep the kfuncs away from a stopped device
>
> Unbinding the driver stops the transport in hid_hw_stop(), then frees
> the reports in hid_close_report(). The HID-BPF kfuncs don't follow
> that: hid_bpf_hw_request() and hid_bpf_hw_output_report() look up the
> report and then use the transport, and hid_bpf_try_input_report() looks
> up the report without driver_input_lock when not called from a device
> event. Any of them racing the unbind uses freed reports, or a stopped
> transport.
>
> hidraw doesn't have that problem as hid_disconnect() cuts its users off
> in hid_hw_stop(), before the transport stops. Do the same for HID-BPF:
> hdev->bpf.started is set once hid_hw_start() succeeds, and
> hid_hw_stop() clears it and waits for the hdev->bpf.srcu readers before
> anything else. The kfuncs check it inside the read side, along with
> hdev->bpf.destroyed.
>
> hid_bpf_input_report() takes driver_input_lock before the SRCU read
> side, and the unbind waits for the readers with driver_input_lock held:
> no reader waits for that lock.
>
> Fixes: ebc0d8093e8c ("HID: bpf: implement HID-BPF through bpf_struct_ops")
> Reported-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
> Closes: https://lore.kernel.org/r/DML8NIYTERIZ.1GLZ1R1VJPLUG@gmail.com
> Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit ebc0d8093e8c
("HID: bpf: implement HID-BPF through bpf_struct_ops") did not introduce
any of the three kfuncs fixed here.  hid_bpf_hw_request() was introduced
earlier, so older stable trees such as 6.6.y that carry it would be
missed.  Should this cite:

  Fixes: 91a7f802d185 ("HID: bpf: introduce hid_hw_request()")

> diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf=
_dispatch.c
> index 3f1c574c1fcd0..32f93b0374109 100644
> --- a/drivers/hid/bpf/hid_bpf_dispatch.c
> +++ b/drivers/hid/bpf/hid_bpf_dispatch.c

[ ... ]

> @@ -653,6 +666,23 @@ int hid_bpf_connect_device(struct hid_device *hdev)
>  }
>  EXPORT_SYMBOL_GPL(hid_bpf_connect_device);
> =20
> +void hid_bpf_start_device(struct hid_device *hdev)
> +{
> +	WRITE_ONCE(hdev->bpf.started, true);
> +}
> +EXPORT_SYMBOL_GPL(hid_bpf_start_device);

[Severity: Medium]
Can a kfunc on a weakly-ordered architecture observe hdev->bpf.started
as true before seeing the reports and transport state initialized during
probe?

hid_bpf_start_device() publishes readiness with plain WRITE_ONCE(), and
hid_bpf_device_usable() checks it with READ_ONCE() after the SRCU read
lock.  Under the kernel memory model, the branch on hdev->bpf.started
does not order subsequent loads in __hid_bpf_hw_check_params() (such as
report_enum->numbered or report->size) or transport state reads.

Pairing smp_store_release(&hdev->bpf.started, true) here with
smp_load_acquire(&hdev->bpf.started) in hid_bpf_device_usable() would
close this window.

> +/* the kfuncs stop using the reports and the transport */
> +void hid_bpf_stop_device(struct hid_device *hdev)
> +{
> +	if (!hdev->bpf.started)
> +		return;

[Severity: Medium]
Can this early return let a concurrent hid_hw_stop() tear down the
transport and free reports while an active kfunc SRCU reader is still
running?

Several callers invoke hid_hw_stop() without holding driver_input_lock
or device_lock(&hdev->dev), for example mousevsc_remove() racing a sysfs
unbind in hid_device_remove():

CPU0                              CPU1
mousevsc_remove()                 hid_device_remove()
  hid_hw_stop()                     hid_hw_stop()
    hid_bpf_stop_device()
      hdev->bpf.started =3D false
      synchronize_srcu(...)
                                      hid_bpf_stop_device()
                                        if (!hdev->bpf.started)
                                          return;
                                      ll_driver->stop()
                                    hid_close_report()  <-- use-after-free

Dropping the early return and calling synchronize_srcu() unconditionally,
as hid_bpf_destroy_device() does, also avoids the data race on the plain
read of hdev->bpf.started.

> +	WRITE_ONCE(hdev->bpf.started, false);
> +	synchronize_srcu(&hdev->bpf.srcu);
> +}
> +EXPORT_SYMBOL_GPL(hid_bpf_stop_device);

[Severity: Medium]
Does this add a redundant non-expedited synchronize_srcu() to every
hid_destroy_device()?

hid_destroy_device() calls hid_bpf_destroy_device(), which sets
hdev->bpf.destroyed and completes synchronize_srcu(), then immediately
calls hid_remove_device() -> hid_hw_stop() -> hid_bpf_stop_device().
Because hdev->bpf.started is still true, hid_bpf_stop_device() runs a
second synchronize_srcu() even though all readers have already drained
and new readers already fail on hdev->bpf.destroyed.

When the second call arrives within the 25 us expedite holdoff,
srcu_should_expedite() falls back to a multi-jiffy non-expedited grace
period, which adds up across multi-device teardown loops like
amdtp_hid_remove().  Skipping synchronize_srcu() once
hid_bpf_destroy_device() has already drained readers would avoid the
extra wait.

> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index 85252fa1699f5..6caf0dcbc7d14 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c
> @@ -2442,6 +2442,8 @@ int hid_hw_start(struct hid_device *hdev, unsigned =
int connect_mask)
>  		}
>  	}
> =20
> +	hid_bpf_start_device(hdev);
> +
>  	return 0;
>  }

[Severity: Medium]
Can calling hid_bpf_start_device() after hid_connect() cause HID-BPF
kfuncs to fail with -ENODEV during probe or reprobe?

hid_connect() already issues transport requests (such as
hidinput_change_resolution_multipliers() -> __hid_request()) and
publishes /dev/hidrawN via hidraw_connect() before returning.  Because
dispatch_hid_bpf_raw_requests() checks only hdev->bpf.destroyed, an
attached hook invoked during hid_connect() (or a udev-triggered syscall
BPF program racing the tail of hid_connect()) hits !hdev->bpf.started in
hid_bpf_device_usable() and gets -ENODEV.

Calling hid_bpf_start_device() right after ll_driver->start() succeeds,
with hid_bpf_stop_device() on the hid_connect() error path, would close
this window.

> @@ -2460,6 +2462,7 @@ EXPORT_SYMBOL_GPL(hid_hw_start);
>   */
>  void hid_hw_stop(struct hid_device *hdev)
>  {
> +	hid_bpf_stop_device(hdev);
>  	if (hdev->io_started)
>  		hid_device_io_stop(hdev);
>  	hid_disconnect(hdev);

[Severity: High]
Can this cause an ABBA deadlock between hdev->driver_input_lock and
hdev->bpf.srcu on device unbind?

Contrary to the commit message, a reader of hdev->bpf.srcu can wait on
hdev->driver_input_lock: hid_bpf_ops_check_member() allows sleepable
hid_hw_request and hid_hw_output_report struct_ops hooks, which run
under srcu_read_lock(&hdev->bpf.srcu) and can call the sleepable kfunc
hid_bpf_input_report() -> down_interruptible(&ctx->hid->driver_input_lock).

CPU0                              CPU1
----                              ----
lock(&hdev->driver_input_lock)
                                  srcu_read_lock(&hdev->bpf.srcu)
synchronize_srcu(&hdev->bpf.srcu)
                                  lock(&hdev->driver_input_lock)

 *** DEADLOCK ***

CPU0: hid_device_remove() -> hid_hw_stop() -> hid_bpf_stop_device()
CPU1: dispatch_hid_bpf_raw_requests() -> e->hid_hw_request() ->
      hid_bpf_input_report()

When CPU1 is a kernel worker (such as hid->led_work) that ignores
signals, unbind wedges permanently while holding device_lock(&hdev->dev)
and driver_input_lock.  Because driver_input_lock is a semaphore,
lockdep will not warn about this inversion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D8
