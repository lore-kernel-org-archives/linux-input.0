Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969905;
	b=Z/IsjZ70eu4SHjC3jDf1sKtLnPwKOaZ3rc1gj3TrmLiVe/NpxWdvUUIdrtjx56gaVtNB
	 Mi3QfpY/n9o9nKHxCinN/Mx5oJ3qLduZ11krAPV8nRTcXO//oYWUCAnPOz6KMIYgA4KIB
	 aiUPoy76FFEZa54VrEFuv+aedwMg+ePwML8GnICe/5wmg1xVBgEgywelewgS3Vhq7gjKO
	 uWXLVWIBQ2QJkUVZ+Q2cdsnrtRQrEd9XJkFYgdVhi0JivTuJwsME0NAvFRdtrPpR965NQ
	 x9JQvfu0ETDET5bi8sdVi5cVrDZO7g1HC2LWJeMA78JYVVzIsTBefoGgG0/XgcRNm8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4bOdzEYgZ3fvYw6lt0ahSUkGkBJrEBdLx5ozFrMMfQ0=;
	b=viuPGO6+2xfVtN18NtBv9l96jeju47kZpa12LqtWOAl2DAti5fPLwTMFejKA4mZLqGDl
	 P+aMwRrqT1wkH810cCR2WJdddrIzOr3UmPb69hqd3aNnVHGlrcoJSZGtuffBAhR7pFmPw
	 +vyoJNU9u9rS52dZgNFvq8cnqPzndFKlDsWcaKkgiWQVCflIkSoORmxMNNm8fZHqzj6Ev
	 JI5OaKiFfP7/YU98ZDgIzedFUhw6KEHuMNrs2mvs1+uYNCaKtrJOXYTG/QYjp8FKCeoXZ
	 xbVyCOIpFt5yIpWM63qhWcf2ToQKS2R3b5BUqDEFlHc+a5lx2dC1jbAg8hwMMA4uJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0T3wXvL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD73606A336;
	Tue, 22 Dec 2026 20:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0T3wXvL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40B1D1F000DA;
	Tue, 22 Dec 2026 20:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969905;
	bh=4bOdzEYgZ3fvYw6lt0ahSUkGkBJrEBdLx5ozFrMMfQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B0T3wXvLXJUzLJACaPuBRrW9k6IvGrW0sP7pklgbjRpd1wB1prlbF4p8R1lXAZh0g
	 7VoKaR9lY+dD9q6gwWa6TlQ9+CuVYZy24kf5ru1fJgc2DMlFGEMRMsQh+D+ee14HuK
	 z9A1EjwGpD3DP9xtlTn6YGpSHSksDEUUmNwNXTpNQahTIzoSxmveQDJ41zdvIu8a1i
	 TW56vUdC1hCyEbUDtjMWQHEJjNmYvFc1LJzWAoOrZB24N9h7I0H5oBvl9ZjQBZU8/s
	 tXDOFPe6wM6ShLLZNVAM1CRHoMZ66EMw3TrPpG773d+ko1u8mYxAtteX4d7etWHAAu
	 bgYmp28jXqBZA==
Message-ID: <sashiko-outbox-284908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/20] HID: bpf: protect the device event buffer with
 hdev->bpf.srcu
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-18-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-18-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 20:05:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] HID: bpf: ABBA deadlock between driver_input_lock and
  hdev->bpf.srcu
- [Medium] HID: bpf: double synchronize_srcu() in stop and unlink paths
- [Medium] HID: bpf: redundant nested SRCU read locks on every HID input
  report
- [Low] HID: bpf: hid_bpf_reg() ignores __hid_bpf_unlink() reconnect
  flag on error
--

commit c6897a7588a73a6f1d0ebebb3c0251061951c959
Author: Benjamin Tissoires <bentiss@kernel.org>

HID: bpf: protect the device event buffer with hdev->bpf.srcu

This patch replaces hdev->bpf.device_data and hdev->bpf.allocated_data with
an RCU-protected struct hid_bpf_event_data tied to the started lifetime of
the device and guarded by hdev->bpf.srcu.  __hid_input_report() now holds
the SRCU read lock across event dispatch via hid_bpf_event_begin() and
hid_bpf_event_end().

> diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf=
_dispatch.c
> index 56e3825931dd7..f8d14969b6275 100644
> --- a/drivers/hid/bpf/hid_bpf_dispatch.c
> +++ b/drivers/hid/bpf/hid_bpf_dispatch.c

[ ... ]

> +void hid_bpf_free_event_data(struct hid_device *hdev)
> +{
> +	struct hid_bpf_event_data *event_data;
> +
> +	event_data =3D unrcu_pointer(xchg(&hdev->bpf.event_data, RCU_INITIALIZE=
R(NULL)));
> +	if (!event_data)
> +		return;
> +
> +	synchronize_srcu(&hdev->bpf.srcu);
> +	kfree(event_data);
> +}

[Severity: Medium]
Does calling synchronize_srcu() here incur a second back-to-back SRCU grace
period on every stop and last-program unlink?

Both hid_bpf_stop_device() and __hid_bpf_unlink() already complete a
synchronize_srcu(&hdev->bpf.srcu) immediately before calling
hid_bpf_free_event_data().  In __hid_bpf_unlink(), hdev->bpf.prog_list_lock
stays held across both grace periods, doubling the time concurrent attach,
detach, and destroy paths block.

On unplug, hid_destroy_device() calls hid_bpf_destroy_device() and then
hid_remove_device() -> hid_hw_stop() -> hid_bpf_stop_device(), serializing
three synchronous SRCU grace periods per HID interface.  Clearing
hdev->bpf.event_data before the first grace period, or freeing it via
call_srcu() with srcu_barrier() in hid_bpf_device_free(), would avoid the
redundant synchronous waits.

[ ... ]

> @@ -684,10 +707,7 @@ void hid_bpf_stop_device(struct hid_device *hdev)
> =20
>  	WRITE_ONCE(hdev->bpf.started, false);
>  	synchronize_srcu(&hdev->bpf.srcu);
> -
> -	kfree(hdev->bpf.device_data);
> -	hdev->bpf.device_data =3D NULL;
> -	hdev->bpf.allocated_data =3D 0;
> +	hid_bpf_free_event_data(hdev);
>  }

[Severity: High]
Can synchronize_srcu() in hid_bpf_stop_device() and
hid_bpf_free_event_data() ABBA deadlock with driver_input_lock?

CPU0                              CPU1
----                              ----
down(&hdev->driver_input_lock)
                                  srcu_read_lock(&hdev->bpf.srcu)
synchronize_srcu(&hdev->bpf.srcu)
                                  down_interruptible(
                                    &hdev->driver_input_lock)

 *** DEADLOCK ***

CPU0: hid_device_remove() -> hid_hw_stop() -> hid_bpf_stop_device()
      -> hid_bpf_free_event_data()
CPU1: hidinput_led_worker() -> hid_hw_output_report()
      -> dispatch_hid_bpf_output_report() -> hid_bpf_input_report()

hid_bpf_ops_check_member() permits sleepable hid_hw_request and
hid_hw_output_report programs, and hid_bpf_input_report() is a sleepable
kfunc that waits on driver_input_lock while hdev->bpf.srcu is held.  When
the request comes from a kernel worker such as hidinput_led_worker() (which
is only canceled later in hid_disconnect()), kernel threads ignore signals
and both tasks deadlock permanently, wedging unbind and reprobe.

While the lock-ordering inversion started in commit "HID: bpf: keep the
kfuncs away from a stopped device", dispatch_hid_bpf_raw_requests() and
dispatch_hid_bpf_output_report() only check hdev->bpf.destroyed and not
hdev->bpf.started, so new readers can still enter after started is cleared
and deadlock on the new synchronize_srcu() in hid_bpf_free_event_data().

> diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_b=
pf_struct_ops.c
> index 00a7c48f13806..c036a5725d8a6 100644
> --- a/drivers/hid/bpf/hid_bpf_struct_ops.c
> +++ b/drivers/hid/bpf/hid_bpf_struct_ops.c

[ ... ]

> @@ -235,6 +261,16 @@ static int hid_bpf_reg(void *kdata, struct bpf_link =
*link)
>  out_unlock:
>  	mutex_unlock(&hdev->bpf.prog_list_lock);
> =20
> +	/* sleepable, outside prog_list_lock: hid_bpf_unreg() waits for srcu un=
der it */
> +	if (!err && ops->hid_device_event) {
> +		err =3D hid_bpf_attach_event_data(hdev);
> +		if (err) {
> +			__hid_bpf_unlink(ops, hdev);
> +			hid_put_device(hdev);
> +			return err;
> +		}
> +	}

[Severity: Low]
Should this check the return value of __hid_bpf_unlink() and call
hid_bpf_reconnect() when it is true?

CPU0                              CPU1
hid_bpf_reg()
  hdev->bpf.rdesc_ops =3D ops
  mutex_unlock(prog_list_lock)
                                  __hid_device_probe()
                                    call_hid_bpf_rdesc_fixup()
                                    hid_bpf_start_device()
                                      started =3D true
  hid_bpf_attach_event_data()
    kzalloc() -> -ENOMEM
  __hid_bpf_unlink(ops, hdev)     <-- returns true, ignored

If ops defines both hid_rdesc_fixup and hid_device_event, a concurrent
probe can apply the rejected program's report descriptor and leave
hdev->bpf_rdesc and a non-zero hdev->bpf_rsize in place after hid_bpf_reg()
fails and unlinks ops.  Calling hid_bpf_reconnect(hdev) when
__hid_bpf_unlink() returns true, as hid_bpf_unreg() does, resets
hdev->bpf_rsize and reprobes the device back to hdev->dev_rdesc.

> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index cab1c7d6b0968..f29bc6891cd3f 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c
> @@ -2127,7 +2127,7 @@ static int __hid_input_report(struct hid_device *hi=
d, enum hid_report_type type,
>  	struct hid_report_enum *report_enum;
>  	struct hid_driver *hdrv;
>  	struct hid_report *report;
> -	int ret =3D 0;
> +	int ret =3D 0, idx;
> =20
>  	if (!hid)
>  		return -ENODEV;
> @@ -2140,6 +2140,8 @@ static int __hid_input_report(struct hid_device *hi=
d, enum hid_report_type type,
>  		return -EBUSY;
>  	}
> =20
> +	idx =3D hid_bpf_event_begin(hid);
> +
>  	if (!hid->driver) {
>  		ret =3D -ENODEV;
>  		goto unlock;
> @@ -2180,6 +2182,7 @@ static int __hid_input_report(struct hid_device *hi=
d, enum hid_report_type type,
>  	ret =3D hid_report_raw_event(hid, type, data, bufsize, size, interrupt);
> =20
>  unlock:
> +	hid_bpf_event_end(hid, idx);
>  	if (!lock_already_taken)
>  		up(&hid->driver_input_lock);
>  	return ret;

[Severity: Medium]
Does wrapping __hid_input_report() in hid_bpf_event_begin() /
hid_bpf_event_end() leave a redundant nested SRCU read lock inside
dispatch_hid_bpf_device_event()?

dispatch_hid_bpf_device_event() still takes guard(srcu)(&hdev->bpf.srcu),
so every HID input report now runs two nested SRCU read-side critical
sections (four full smp_mb() barriers and four per-CPU counter updates
under CONFIG_TREE_SRCU), even when no BPF program is attached.  This hits
the hot hid_irq_in() path on high-rate USB HID devices (1000-8000 Hz), and
adds a third nested pair when reports are injected through
__hid_bpf_input_report().

If the two KUnit callers in drivers/hid/bpf/hid_bpf_kunit.c also hold
hid_bpf_event_begin() / hid_bpf_event_end(), dispatch_hid_bpf_device_event()
can rely on the caller's SRCU read lock instead of nesting another one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D18
