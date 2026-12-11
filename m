Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988588;
	b=J3N1D+SWwcZENnRybcSZjBut+uCDe7Y8VcfV7LAssfRaIfbAKQ8gQ/B8OuX31s1nQK/o
	 Y1KYiYpssrZpqdNXyvkc7OO84C7QmxosgwCeKGIGgfhJVf6NOGFFhtO0W61VCDWi4E3jY
	 YdgAFtEIDSAUzOCMfF1ZGq/6bW4b8cBlmr8QulErB01ft0CdsqZIkzypPL5tdGD0Q2c2Y
	 FLrih0lb3Tf1kzUzftDsbrrt7HtxrMFfHREeDmsURffMAbEwUgYxAoUrtz4E2KIpJemtr
	 UALuzs7m1SKudgzMqDsZWuCC9zLxZruZ2nrQXhTcTcENs+MYG2BI9D9odZ9fGk3DARg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GNxq0AYohMqSoYhEbm+PCTWWRgJCRmHJK4CsFrqzVlc=;
	b=QcU5L889uWcpiDHqtI9hEM4dwhxUwb9zZtV7VJpl1Kmsuw0wWdNikpAPZWRwMlRNbK+z
	 qllc6xlej91tj/bGx3zc1CGBJziloKrnABuBNAqW9jTkq40S0P6h26k1+JY/IZjdjtLLI
	 m/gQ1ebrlkyxQobzkFEcghQZjbSSr9H8C4HFD9BMI9fDZEmwYac1d7hZo8DfjmPSPPfew
	 1eeqWHqWKaI+WOWsZAhq3bcnWEapTKn0uFyaNNejYzmXVoOPlJDEASXG1Xs4DLH5UrQXI
	 wxF/xRFzyxqsECGks4XkJFgrZKSbPpZxenNx5rUknuJilAtzdTHQ0A7Bn97xLA2gu8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="idI/9rV1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F020606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 11:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idI/9rV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C8D1F00A04;
	Fri, 11 Dec 2026 11:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988587;
	bh=GNxq0AYohMqSoYhEbm+PCTWWRgJCRmHJK4CsFrqzVlc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=idI/9rV1kjllw4QNBok2YHxLhuaYLlRFxP2uDlLxGenuSNhpBxPZmI5CfR9OnEVek
	 kIuwrHBXoR/TR8PDW+dUmAo3BrggDtN2SIcXpK/WW5GzzOLoARCdgLzt9e7zhk7xnj
	 bU0EjKQa4pGD9qn3YP3iBXZ60RsLR7GNUCHP9tuDHNYzEtRSN9nU583cyYQzv49Qdy
	 kKyoeYSvCq2B0hIntln1PQ0nBHv53IsjGcCuFmVKaDWDqOBVmAIttfz8CdensSWgyC
	 6vZkPW0Lrpx/1JboIKcPJ+YF/peItyB9x53H4z+aLKI+ZfZGaNlhzHoPyoo5WUm8zr
	 sjOcxfaV2JXzQ==
Message-ID: <sashiko-outbox-263271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 5/6] HID: intel-thc-hid: intel-ipts: Handle system
 sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211091726.724817-5-emfox@debian.org>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-5-emfox@debian.org>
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
Date: Fri, 11 Dec 2026 11:29:47 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] HID: intel-ipts: thc_ipts_stop() skips quiesce after
  touch_set failure
- [Medium] HID: intel-ipts: unlocked resume buffer reallocation races
  HID requests
- [Medium] HID: intel-ipts: resume flag reset races with
  thc_ipts_get_feature()
- [Medium] HID: intel-ipts: thc_ipts_start() enables IRQs before setting
  THC_IPTS_UP
- [Medium] HID: intel-ipts: heap overflow in thc_ipts_buf_alloc() on
  resume
- [Medium] HID: intel-ipts: skip hid_driver_suspend() and
  hid_driver_reset_resume()
--

commit 4415c00fa0f76396a85359eb618ac83c7e96426f
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Handle system sleep

This commit adds system sleep and hibernation PM callbacks to intel-ipts,
stopping the port on suspend and restarting it on resume while keeping the
HID device registered.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> index 271b12bbbe7fd..5f4e9f384baf6 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -499,6 +499,61 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	pci_clear_master(pci);
>  }
> =20
> +static int thc_ipts_suspend(struct device *dev)
> +{
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +
> +	/*
> +	 * Only the port goes down; the HID device stays registered, so the
> +	 * hidraw node survives.
> +	 */
> +	thc_ipts_stop(idev);
> +
> +	return 0;
> +}

[Severity: Medium]
Should thc_ipts_suspend() call hid_driver_suspend() and thc_ipts_resume()
call hid_driver_reset_resume() when keeping idev->hid registered across a
hardware reset?

hid_bus_type has no PM callbacks of its own, so bound HID drivers only learn
about system sleep and controller resets when the transport driver invokes
those helpers.  Because thc_ipts_hid_add() registers a generic BUS_PCI HID
device using the controller's vendor/product IDs and report descriptor,
drivers such as hid-multitouch or wacom can bind; without
hid_driver_reset_resume(), mt_reset_resume() never runs after resume to
release stuck multitouch slots or restore device modes.

> +
> +static int thc_ipts_resume(struct device *dev)
> +{
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	/*
> +	 * A restore brings the global enable back while the port is down: mask
> +	 * before starting; the HID device stays registered.
> +	 */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	ret =3D thc_ipts_start(idev);

[Severity: Medium]
Can thc_ipts_buf_alloc() overflow idev->feature or idev->desc on resume if
the controller reports a larger max_rx within the same 4 KiB page?

On probe, thc_ipts_buf_alloc() rounds idev->max_rx up to SZ_4K for
idev->rx_frame and stores that rounded size in idev->buf_rx, but allocates
idev->desc and idev->feature with the unrounded idev->max_rx:

drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c:thc_ipts_buf_alloc() {
	size_t rx =3D round_up(idev->max_rx, SZ_4K);

	if (idev->rx_frame) {
		if (rx <=3D idev->buf_rx && idev->max_tx <=3D idev->buf_tx)
			return 0;
    ...
	idev->desc =3D kmalloc(idev->max_rx, GFP_KERNEL);
	idev->feature =3D kmalloc(idev->max_rx, GFP_KERNEL);
    ...
	idev->buf_rx =3D rx;
}

On resume, thc_ipts_start() updates idev->max_rx from idev->cfg before
calling thc_ipts_dma_start() -> thc_ipts_buf_alloc().  If max_rx grows
without crossing the 4 KiB boundary (for example from 2048 to 4096 bytes),
the reuse check returns early without reallocating, and thc_ipts_feature()
copies up to the new idev->max_rx into the smaller idev->feature buffer,
causing a slab heap out-of-bounds write.  Allocating idev->desc and
idev->feature with size rx, or tracking their unrounded size, would avoid
this.

[Severity: Medium]
Can thc_ipts_buf_alloc() free idev->tx_frame and idev->feature while a
concurrent HID request is still using them?

Keeping idev->hid registered across sleep allows non-freezable callers such
as hidinput_led_worker() on system_wq to invoke thc_ipts_send() during
resume.  thc_ipts_send() reads idev->tx_frame before acquiring idev->tx_loc=
k,
while thc_ipts_buf_alloc() frees and reallocates the buffers without holding
idev->tx_lock or idev->feature_lock:

CPU0 (resume)                       CPU1 (hidinput_led_worker)
thc_ipts_resume()                   thc_ipts_send()
  thc_ipts_start()                    frame =3D idev->tx_frame;
    ...                               mutex_lock(&idev->tx_lock);
    thc_ipts_buf_alloc()
      thc_ipts_buf_free()
        kfree(idev->tx_frame);
      idev->tx_frame =3D kmalloc(...);
    idev->state =3D THC_IPTS_UP;
                                      put_unaligned_le32(..., frame);
                                        <-- use-after-free

The same missing synchronization affects idev->feature: a concurrent
thc_ipts_get_feature() copying from idev->feature under idev->feature_lock
can hit a use-after-free or NULL pointer dereference when
thc_ipts_buf_alloc() replaces it.  Reading idev->tx_frame after taking
idev->tx_lock and holding tx_lock and feature_lock around buffer replacement
would close both races.

[Severity: Medium]
Can thc_ipts_start() clearing idev->stopping and idev->feature_off without
idev->feature_lock permanently disable feature reports?

thc_ipts_stop() sets idev->stopping =3D true and wakes idev->wq, but does n=
ot
increment idev->recover_seq or synchronize with idev->feature_lock.  On
resume (for example after an aborted suspend), thc_ipts_start() immediately
clears idev->stopping and idev->feature_off:

CPU0 (suspend / resume)             CPU1 (thc_ipts_get_feature)
                                    wait_event_timeout(&idev->wq, ...)
thc_ipts_stop()
  idev->stopping =3D true;
  wake_up(&idev->wq);
thc_ipts_start()
  idev->stopping =3D false;
  idev->feature_off =3D false;
                                    mutex_lock(&idev->feature_lock);
                                    /* !feature_done, stopping =3D=3D false=
 */
                                    ret =3D -ETIMEDOUT;
                                    idev->feature_off =3D true;
                                      <-- channel stays shut

Because stopping is already false and recover_seq did not advance,
thc_ipts_get_feature() treats the suspend-dropped reply as a timeout and
sets idev->feature_off =3D true, making all subsequent feature queries fail
with -EIO until the next sleep cycle.  In addition, the unlocked
WRITE_ONCE(idev->feature_off, false) in thc_ipts_start() has a data race
with the plain idev->feature_off read under idev->feature_lock in
thc_ipts_get_feature().

[Severity: Medium]
Can enabling interrupts before setting THC_IPTS_UP in thc_ipts_start()
clobber a failed recovery state on resume?

On resume idev->hid is already non-NULL, so thc_ipts_start() publishes
THC_IPTS_DMA, calls thc_interrupt_enable(idev->thc, true), and only then
writes idev->state =3D THC_IPTS_UP:

CPU0 (resume)                       CPU1 (irq / recover_work)
thc_ipts_start()
  idev->state =3D THC_IPTS_DMA;
  thc_interrupt_enable(..., true);
                                    thc_ipts_thread()
                                      thc_ipts_request_recover()
                                    thc_ipts_recover()
                                      thc_rxdma_reset() fails
                                      idev->state =3D THC_IPTS_CONFIG;
  if (READ_ONCE(idev->hid))
    idev->state =3D THC_IPTS_UP;
      <-- overwrites THC_IPTS_CONFIG

Once THC_IPTS_CONFIG is overwritten back to THC_IPTS_UP, later
thc_ipts_send() calls submit writes to a masked engine and stall until
timeout instead of failing with -ENODEV, and a shared IRQ causes
thc_ipts_thread() to unmask the failed engine.  A shared IRQ arriving
between setting THC_IPTS_DMA and calling thc_interrupt_enable(..., true) can
also schedule thc_ipts_recover() only for thc_ipts_start() to unmask
interrupts concurrently with thc_rxdma_reset().

> +	if (ret)
> +		thc_ipts_stop(idev);

[Severity: Medium]
Does thc_ipts_stop() skip re-quiescing the THC port if
thc_ipts_touch_set(idev, true) fails inside thc_ipts_start()?

thc_ipts_start() calls thc_interrupt_quiesce(idev->thc, false) before
thc_ipts_touch_set(idev, true), and only advances idev->state from
THC_IPTS_RESET to THC_IPTS_CONFIG after thc_ipts_touch_set() succeeds.  When
thc_ipts_touch_set() fails, the unwind call to thc_ipts_stop() guards
thc_interrupt_quiesce(idev->thc, true) with READ_ONCE(idev->state) >=3D
THC_IPTS_CONFIG, leaving the port unquiesced while moving idev->state to
THC_IPTS_DOWN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796968819.gi=
t.emfox@debian.org?part=3D5
