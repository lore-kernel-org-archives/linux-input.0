Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680635;
	b=LrIkRCIyHKTowi10NQV5f2lVpdLdH1WgQQueFR9upQvortaToSmlmzR2JztRnaxwxBNw
	 sHIsC6LDQwK3Fg+yPth8Ix3G2UYShYbA35D+dwr+0NyVaZQNM90El36X8xSGfPfayn4yz
	 GuMyh+MiK6tN+AIuEdlC7KB7dv7cUAVdqki/jtuCtpRHWwhexph8J/VvJJdDA2PoJYQnN
	 Nri1Sg209iSCybuwQ66+9XIRjOSiWd88nPBrkYuQvjhQIGiIvSXrRm6eW3SmM3VJ+/oFu
	 2fHyZYLDManlqd4SIvXRV2wUq+TOo/n5GmVp0YFm9EOGa+wY2frMKHMrjDY0jhSu9oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rsMj4iXvqXbZyD6EpUnWu1P4zSi2UWIeM2hr4s3BVN8=;
	b=q08rZdG8/fx5vmjpxR7x5uZgGMo08VSRoSbQU4xZ0XplaeneFDhvF+NHQ9xvXXDcOFLC
	 VIi+xDwIZ4AAlW2zr+PFime1KySK/I6Cp/KbNSQ1vYS6i+U8UiOx7tAXTsAy/aOXmUxZ4
	 4SnSM5HwyOayHtIjB0teCQHVMQMPn+7OmuTXVPil7QaUwg5zUFowzQYrnZNvKEvhCHOYX
	 cCLPuDSXelNpI8xIMEGY4pRdsV9/HwBkbmEnPuk04p3+p0iGisHp70X3QWcHffPdX8IhN
	 TbmEbNSwhJwp2+TOMohOp18DHiCl/YVZK24D2yAvkp4gHQJ1rQvMZ+p6YGc0Ke7TjPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzHO5nfK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F00606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 11:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzHO5nfK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1DCA1F000D9;
	Sat, 19 Dec 2026 11:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680635;
	bh=rsMj4iXvqXbZyD6EpUnWu1P4zSi2UWIeM2hr4s3BVN8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XzHO5nfKNicaEkitn6iXvxelgZeJODCH0mZY0n6ArzC6A6eVEC8dPD3tRp6Kirh2X
	 L1ik+4rlAyGTmFwLbM6NqxkDAv/fYHPHeo4t4cAHOOBSepL7Yocij7pGt0GHONRzNI
	 Ca7haJNlOdndTaFINmIoT5bVknp484kFEcXE2F1KszVI4+ZrPsh8d/xYgFI9AJ8C9l
	 uY020uWWMfB66+bAEKUlqJYBtQpk6SfOoqIOpB4yeBK9UsJ89YyUEV9ygBzYzPb4H6
	 rkFVXQJGH5flItHP2JgmRhFNyM5pAPQVN/V+6p1P1vrCUwLi+0+fYgFm2WQTWmiRmh
	 PB+IDqh09dwaQ==
Message-ID: <sashiko-outbox-279411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 5/6] HID: intel-thc-hid: intel-ipts: Handle system
 sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261219112741.11-6-emfox@debian.org>
References: <20261219112741.11-1-emfox@debian.org>
 <20261219112741.11-6-emfox@debian.org>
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
Date: Sat, 19 Dec 2026 11:43:54 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] HID: intel-ipts: thc_ipts_stop() skips quiesce after
  touch_set failure
- [Medium] HID: intel-ipts: thc_ipts_send() caches tx_frame outside
  tx_lock on resume
- [Medium] HID: intel-ipts: resume flag reset races with
  thc_ipts_get_feature()
- [Medium] HID: intel-ipts: missing hid_driver_suspend() and
  hid_driver_reset_resume()
- [Medium] HID: intel-ipts: NULL deref in release_dma_buffers() on
  resume OOM
- [Medium] HID: intel-ipts: thc_ipts_start() state update races with
  recovery
- [Medium] HID: intel-ipts: shared INTx storm before
  thc_ipts_resume_noirq()
- [Medium] HID: intel-ipts: heap overflow in thc_ipts_buf_alloc() across
  resume
--

commit b0e05e1e58bc10b08462f10c43380cff3cc66314
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Handle system sleep

This commit adds system sleep PM callbacks to the intel-ipts PCI driver so
the THC port is stopped on suspend and restarted on resume while keeping
the HID device registered.  It also adds a resume_noirq callback to mask
the controller interrupt early.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> index 8bcec19acfa98..eb4c332177a1a 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -494,6 +494,53 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	pci_clear_master(pci);
>  }
> =20
> +static int thc_ipts_suspend(struct device *dev)
> +{
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +
> +	thc_ipts_stop(idev);
> +
> +	return 0;
> +}

[Severity: Medium]
Should thc_ipts_suspend() call hid_driver_suspend() and thc_ipts_resume()
call hid_driver_reset_resume() when keeping idev->hid registered across
sleep?

hid_bus_type defines no dev_pm_ops, so the PM core does not notify bound
HID drivers on its own.  Because thc_ipts_stop() and thc_ipts_start()
assert and release hardware reset on the touch controller, skipping these
notifications leaves bound drivers such as hid-multitouch or wacom without
contact release and without restoring feature-report modes wiped by reset.

> +
> +static int thc_ipts_resume(struct device *dev)
> +{
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	ret =3D thc_ipts_start(idev);

[Severity: Medium]
Can thc_ipts_send() use-after-free or dereference NULL on idev->tx_frame
when racing with thc_ipts_resume()?

thc_ipts_send() loads idev->tx_frame into a local pointer before acquiring
idev->tx_lock and before checking THC_IPTS_RECOVER_STOPPING or idev->state.
Because idev->hid stays registered across sleep, a non-freezable caller
such as hidinput_led_worker() on system_wq can cache the old pointer while
thc_ipts_start() -> thc_ipts_buf_alloc() frees and reallocates
idev->tx_frame without holding idev->tx_lock if the controller reports
larger buffer sizes on resume:

CPU0 (resume)                     CPU1 (hidinput_led_worker)
thc_ipts_resume()                 thc_ipts_send()
  thc_ipts_start()                  frame =3D idev->tx_frame
    thc_ipts_buf_alloc()
      thc_ipts_buf_free()
      idev->tx_frame =3D kmalloc()
    state =3D THC_IPTS_DMA
                                    mutex_lock(&idev->tx_lock)
                                    memcpy(frame + ..., data, len)
                                      <-- use-after-free

The same race produces a NULL pointer dereference if a previous resume
failed allocation and left idev->tx_frame NULL.  Loading idev->tx_frame
under idev->tx_lock after the state checks and serializing
thc_ipts_buf_alloc() with idev->tx_lock would avoid this.

[Severity: Medium]
Can thc_ipts_buf_alloc() leave idev->feature and idev->desc undersized
after resume and overflow the slab?

drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c:thc_ipts_buf_alloc() {
	size_t rx =3D round_up(idev->max_rx, SZ_4K);

	if (idev->rx_frame) {
		if (rx <=3D idev->buf_rx && idev->max_tx <=3D idev->buf_tx)
			return 0;
	...
	idev->rx_frame =3D kmalloc(rx, GFP_KERNEL);
	idev->tx_frame =3D kmalloc(idev->max_tx, GFP_KERNEL);
	idev->desc =3D kmalloc(idev->max_rx, GFP_KERNEL);
	idev->feature =3D kmalloc(idev->max_rx, GFP_KERNEL);
	...
	idev->buf_rx =3D rx;
}

idev->buf_rx stores the 4 KiB-rounded rx, while idev->desc and
idev->feature are allocated with the unrounded idev->max_rx.  If
idev->max_rx grows across resume within the same 4 KiB page (for example
from 2048 to 4096 bytes), rx <=3D idev->buf_rx stays true and reallocation =
is
skipped.

thc_ipts_feature() then clamps to the new idev->max_rx and writes past the
end of idev->feature, and thc_ipts_get_feature() reads those out-of-bounds
bytes back to userspace.  thc_ipts_descriptor() has the same overflow on
idev->desc if the HID driver is rebound after resume.  Allocating
idev->desc and idev->feature with size rx (or tracking their unrounded
allocation size) would prevent this.

[Severity: Medium]
Can clearing THC_IPTS_RECOVER_STOPPING and resetting feature_state in
thc_ipts_start() race with an in-flight thc_ipts_get_feature() and
permanently disable feature reports?

thc_ipts_stop() sets THC_IPTS_RECOVER_STOPPING and wakes &idev->wq without
bumping idev->recover_seq or waiting for thc_ipts_get_feature() callers to
finish, and thc_ipts_start() clears the flags and resets feature_state to
THC_IPTS_FEATURE_IDLE:

CPU0 (suspend/resume)             CPU1 (thc_ipts_get_feature)
                                  thc_ipts_send(..., &seq)
                                  wait_event_timeout(&idev->wq, ...)
thc_ipts_stop()
  set_bit(RECOVER_STOPPING)
  wake_up(&idev->wq)
thc_ipts_start()
  clear_bit(RECOVER_STOPPING)
  feature_state =3D FEATURE_IDLE
                                  mutex_lock(&idev->feature_lock)
                                  recover_seq =3D=3D seq, flags clear
                                  feature_state =3D FEATURE_OFF
                                    <-- permanent feature lockout

Because recover_seq still matches seq and all recover_state bits are clear,
thc_ipts_get_feature() misclassifies the suspend-dropped request as
-ETIMEDOUT and sets THC_IPTS_FEATURE_OFF, failing all future feature
queries with -EIO.  If another post-resume caller starts a new feature
request before CPU1 reacquires feature_lock, CPU1 can also overwrite the
new request's feature_state or consume its reply buffer.

[Severity: Medium]
Can thc_ipts_start() overwrite a THC_IPTS_CONFIG downgrade from a failed
recovery after unmasking interrupts on resume?

thc_ipts_start() publishes THC_IPTS_DMA, calls
thc_interrupt_enable(idev->thc, true), and only then writes THC_IPTS_UP
when idev->hid is non-NULL:

CPU0 (resume)                     CPU1 (IRQ / recover_work)
thc_ipts_start()
  state =3D THC_IPTS_DMA
  thc_interrupt_enable(..., true)
                                  thc_ipts_thread()
                                    schedule_work(&idev->recover_work)
                                  thc_ipts_recover()
                                    thc_rxdma_reset() fails
                                    state =3D THC_IPTS_CONFIG
  if (READ_ONCE(idev->hid))
    state =3D THC_IPTS_UP             <-- overwrites THC_IPTS_CONFIG

Subsequent thc_ipts_send() calls then stall until timeout on a dead port
instead of returning -ENODEV, and a shared IRQ causes thc_ipts_thread() to
unmask the broken receive engine.  A shared IRQ arriving between setting
THC_IPTS_DMA and calling thc_interrupt_enable(idev->thc, true) can also
start recovery with interrupts masked, which thc_ipts_start() then
prematurely unmasks.

> +	if (ret)
> +		thc_ipts_stop(idev);
> +
> +	return ret;
> +}

[Severity: Medium]
Does unwinding a failed thc_ipts_start() via thc_ipts_stop() leave the THC
port unquiesced if thc_ipts_touch_set(idev, true) fails?

thc_ipts_start() calls thc_interrupt_quiesce(idev->thc, false) while
idev->state is still THC_IPTS_RESET and only advances idev->state to
THC_IPTS_CONFIG after thc_ipts_touch_set(idev, true) succeeds.  When
thc_ipts_touch_set() fails, thc_ipts_stop() skips
thc_interrupt_quiesce(idev->thc, true) because it checks
READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG, transitioning to THC_IPTS_DOWN
with THC_M_PRT_CONTROL_THC_DEVINT_QUIESCE_EN still cleared.

[Severity: Medium]
Can calling thc_ipts_stop() after a thc_dma_allocate() failure on resume
trigger a NULL pointer dereference in release_dma_buffers()?

thc_ipts_dma_start() calls thc_dma_set_max_packet_sizes(), marking both
THC_RXDMA2 and THC_TXDMA as THC_DMA_ENABLED while their prd_tbls pointers
are NULL.  If thc_dma_allocate() fails, it only rolls back earlier channels
(while (chan--)), leaving the failing channel or later enabled channels in
THC_DMA_ENABLED with prd_tbls =3D=3D NULL, so thc_ipts_stop() ->
thc_dma_release() hits:

drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c:release_dma_buffers() {
	...
	memset(config->prd_tbls, 0, prd_tbls_size);

	if (config->prd_tbls) {
		dma_free_coherent(dev->dev, prd_tbls_size, config->prd_tbls,
				  config->prd_tbls_dma_handle);
	...
}

Separately, if sgl_alloc() in setup_dma_buffers() returns a non-NULL
scatterlist with nent > PRD_ENTRIES_NUM, it returns -ENOMEM without calling
sgl_free(), leaking that scatterlist because sgls_nent[i] is still 0.

> +
> +/*
> + * Mask as soon as configuration space is back: the line may already be
> + * asserted.
> + */
> +static int thc_ipts_resume_noirq(struct device *dev)
> +{
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	return 0;
> +}

[Severity: Medium]
Is masking GBL_INT_EN in thc_ipts_resume_noirq() early enough to prevent an
interrupt storm on a shared legacy INTx line?

pci_pm_resume_noirq() and pci_pm_restore_noirq() run
pci_pm_default_resume_early() first, powering the device to D0 and
restoring PCI_COMMAND with INTx enabled before calling
thc_ipts_resume_noirq().  If another device sharing the same INTx line
holds IRQF_NO_SUSPEND (or wakeup armed), suspend_device_irq() leaves the
IRQ enabled across sleep.

If the THC line is already asserted when PCI_COMMAND is restored,
thc_ipts_hardirq() sees idev->state < THC_IPTS_DMA and returns IRQ_NONE
without masking GBL_INT_EN, causing a level-triggered interrupt storm that
can permanently disable the shared IRQ line before thc_ipts_resume_noirq()
runs.  Calling pci_intx(pci, 0) on suspend and re-enabling it after masking
GBL_INT_EN in thc_ipts_resume_noirq() would avoid this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219112741.11-1=
-emfox@debian.org?part=3D5
