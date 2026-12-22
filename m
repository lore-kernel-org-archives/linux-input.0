Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929461;
	b=qTRqDxkLxqEV5Hco3Yjb8qtN7BjFhaEBE0vvD3P7VmE1+fIYP4/txrUwoWl5X3HUZGg1
	 +cFN8Cgs5mMYdv6k0X/OCLSc9R6XYq76L3rLVfCt7uVPQWsj0gm+Ko/XpVd8v+UFRXfI7
	 vB0yF/MNRsiZKYRDJOg5307A13s79dU5qZe8pO+WT5owwupWnuoyc/XGoQMBXstWjX+eM
	 t1P3XRkz7Y2Y4JxC23Q8mfVkAq+wiHIe39V56IuZuPAqovetbLA/da07qwg2N3njygFza
	 9sYMCl6sRQxorjjrPq1bKRL6Etx6yJ06zJahlkXauF0LTtCn2Nij/HpQcziOumTDWFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z0DLv0+uT9tx+qmdS0zxgOR5jsSPXq7bz3B642b/0Ys=;
	b=HlHWNR+DH2afcpTfVVAJnI5azhsubE8+kCf5i1bUIJv5Yp+dJEhLUO8mSzCKvmI5fIzz
	 ZlPkkKsH6J0Ib6om1KqyK7twlh9oAcXi1oA7aY6Ucssx9BiVl2KjscWKNnS7XJ0sckXmi
	 zssT+8mTiJX6iVF9ctgZsLS3RDk+8Qfh9otVj8GzDYWXiWYMH0DrUMrBgOVNhk7O83a6p
	 Puaw32/KdN+JM9U6f8QWQYZy46vForNyXhxaYatrGfIYo5TQH3ROvFIxrvGH9MmyZmk/i
	 rwmuUz3tknJy2XbXn7VoBNPjvRbpxIkYo/i8xQY2AjBpyhcVXoEfh3dG5SnjY9x5XBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ipdmQB/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA36606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 08:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipdmQB/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A35CF1F000DA;
	Tue, 22 Dec 2026 08:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929460;
	bh=z0DLv0+uT9tx+qmdS0zxgOR5jsSPXq7bz3B642b/0Ys=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ipdmQB/iKC90qv/bz6Ves8xqFbNPGFs0Fbt2lZn4lkISBrFGS4CgX+60RTQPr2Nb9
	 uCJ6lG/pL6UizDHd9aFcylj1KgMpVIellJWyz3JkFjpNEbhkM4H87TLAvVHI3/R6R/
	 vaY1wAi7xhiYjWL999PQppnG175oxbCt13Y2yx5Ast1mxybiZe398gBGZSS50aEAeA
	 hFSH8ZhokrWwqlUEFmIBjs8MhV38Re1Amdxe3Ju2BSAQXnkRXCQbahiZUKtaG6h+Fv
	 LA4VcuS8t32Bdgbr0xtQVJllRJz/B1JLmvx//xkLY6DG8aTSjTdyk03U1go9ohKZUO
	 WDg5sccBr54bQ==
Message-ID: <sashiko-outbox-284023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 5/6] HID: intel-thc-hid: intel-ipts: Handle system
 sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222083114.4-6-emfox@debian.org>
References: <20261222083114.4-1-emfox@debian.org>
 <20261222083114.4-6-emfox@debian.org>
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
Date: Tue, 22 Dec 2026 08:51:00 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] HID: intel-ipts: missing hid_driver_suspend() and
  hid_driver_reset_resume()
- [Medium] HID: intel-ipts: thc_ipts_stop() skips quiesce after
  touch_set failure
- [Medium] HID: intel-ipts: thc_ipts_send() caches tx_frame outside
  tx_lock on resume
- [Medium] HID: intel-ipts: thc_ipts_start() unmasks IRQ racing with
  shared-IRQ recovery
- [Medium] HID: intel-ipts: stop/start reset recover_state without
  bumping recover_seq
- [Medium] HID: intel-ipts: heap overflow in thc_ipts_buf_alloc() across
  resume
- [Medium] HID: intel-ipts: thc_ipts_start() state update races with
  recovery on resume
- [Medium] HID: intel-ipts: shared INTx storm before
  thc_ipts_resume_noirq()
- [Medium] HID: intel-ipts: NULL deref in release_dma_buffers() on
  resume OOM
- [Medium] HID: intel-ipts: thc_ipts_stop() race lets shared IRQ
  re-queue recover_work
--

commit dcc76a991fb764af8aa2e0ad1dadb76eb740c889
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Handle system sleep

This commit adds system sleep PM callbacks to intel-ipts that stop the
THC port on suspend, mask the interrupt early in resume_noirq, and
restart the port on resume while keeping the HID device registered.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> index 3900514c4c898..5f6ea164e58e4 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -522,6 +522,53 @@ static void thc_ipts_remove(struct pci_dev *pci)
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
Can a shared INTx interrupt re-queue recover_work during thc_ipts_stop()
after cancel_work_sync() has already returned?

In thc_ipts_stop(), cancel_work_sync(&idev->recover_work) runs while
idev->state is still >=3D THC_IPTS_DMA, and recover_state is moved from
THC_IPTS_RECOVER_STOPPING to THC_IPTS_RECOVER_STOPPED before the final
synchronize_irq():

CPU0                              CPU1
thc_ipts_stop()
  recover_state =3D RECOVER_STOPPING
  cancel_work_sync(&recover_work)
                                  thc_ipts_hardirq()
                                    state >=3D THC_IPTS_DMA (true)
  thc_ipts_dma_stop()
  state =3D THC_IPTS_DOWN
  recover_state =3D RECOVER_STOPPED
                                    recover_state =3D=3D RECOVER_STOPPED
                                    return IRQ_WAKE_THREAD
                                  thc_ipts_thread()
                                    thc_interrupt_handler()
                                    thc_ipts_request_recover()
                                      schedule_work(&recover_work)  <--
  synchronize_irq(idev->irq)

Because thc_ipts_request_recover() accepts THC_IPTS_RECOVER_STOPPED, a
latched RxDMA2 or error status bit schedules recover_work on the
non-freezable system_wq right before thc_ipts_suspend() returns.
thc_ipts_recover() can then touch MMIO or re-enable interrupts while the
device enters D3, or race with thc_ipts_resume().  Keeping recover_state
at THC_IPTS_RECOVER_STOPPING across synchronize_irq() (or checking
idev->state < THC_IPTS_DMA in thc_ipts_thread()) would close this window.

[Severity: Medium]
Does thc_ipts_stop() leave an in-flight thc_ipts_get_feature() waiter
able to miss the stop signal and latch THC_IPTS_FEATURE_OFF?

thc_ipts_stop() wakes idev->wq while recover_state is
THC_IPTS_RECOVER_STOPPING and then writes THC_IPTS_RECOVER_STOPPED
without incrementing idev->recover_seq; thc_ipts_start() similarly
resets recover_state to THC_IPTS_RECOVER_NONE and feature_state to
THC_IPTS_FEATURE_IDLE without bumping recover_seq:

CPU0                              CPU1
thc_ipts_get_feature()
  thc_ipts_send(..., &seq)
                                  thc_ipts_stop()
                                    recover_state =3D RECOVER_STOPPING
                                    wake_up(&idev->wq)
                                    recover_state =3D RECOVER_STOPPED
  wait_event_timeout(idev->wq,
    recover_seq !=3D seq ||
    recover_active(recover_state))  <-- both false; times out
  feature_state =3D FEATURE_OFF

Because recover_seq never changed and thc_ipts_recover_active() is false
for RECOVER_STOPPED and RECOVER_NONE, the waiter times out and latches
THC_IPTS_FEATURE_OFF, failing all later feature queries with -EIO until
the next port restart.  If resume resets feature_state to IDLE while a
previous caller is about to reacquire feature_lock, that caller can also
clobber or steal a new post-resume feature request.  Bumping recover_seq
in thc_ipts_stop() before waking waiters matches thc_ipts_recover().

> +
> +static int thc_ipts_resume(struct device *dev)
> +{
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	ret =3D thc_ipts_start(idev);
> +	if (ret)
> +		thc_ipts_stop(idev);
> +
> +	return ret;
> +}

[Severity: Medium]
Should thc_ipts_suspend() and thc_ipts_resume() call
hid_driver_suspend() and hid_driver_reset_resume() on idev->hid?

hid_bus_type defines no dev_pm_ops, so the PM core does not notify bound
HID drivers across system sleep.  Since thc_ipts_stop() and
thc_ipts_start() assert hardware reset while keeping idev->hid
registered, drivers such as hid-multitouch or hid-generic will miss
their suspend and reset_resume callbacks, leaving active contacts stuck
or feature modes lost after resume.

[Severity: Medium]
Can thc_ipts_buf_alloc() skip reallocation on resume and leave
idev->feature and idev->desc undersized for a larger idev->max_rx?

thc_ipts_resume() calls thc_ipts_start() -> thc_ipts_buf_alloc() while
the buffers from probe are still allocated:

drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c:thc_ipts_buf_alloc() {
    ...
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
}

idev->buf_rx stores the 4 KiB-rounded rx, but idev->desc and
idev->feature are allocated with the unrounded idev->max_rx.  If the
controller reports a larger max_rx after resume that still rounds up to
the same 4 KiB multiple, the reuse check returns 0 without reallocating,
and thc_ipts_feature() or thc_ipts_descriptor() then copies up to the
new idev->max_rx bytes past the end of the slab buffer.  Allocating
idev->desc and idev->feature with size rx avoids the mismatch.

[Severity: Medium]
Can thc_ipts_send() dereference a freed or NULL idev->tx_frame when a
concurrent HID request races with thc_ipts_resume()?

With idev->hid kept registered across sleep, a non-freezable worker such
as hidinput_led_worker() can enter thc_ipts_send() during resume.
thc_ipts_send() reads idev->tx_frame into a local variable before taking
idev->tx_lock, while thc_ipts_buf_alloc() frees and reallocates
idev->tx_frame without holding idev->tx_lock:

CPU0                              CPU1
thc_ipts_send()
  frame =3D idev->tx_frame
                                  thc_ipts_resume()
                                    thc_ipts_start()
                                      thc_ipts_buf_alloc()
                                        thc_ipts_buf_free()
                                        idev->tx_frame =3D kmalloc(...)
                                      state =3D THC_IPTS_UP
  guard(mutex)(&idev->tx_lock)
  memcpy(frame, ...)  <-- use-after-free

If the controller reports a larger buffer on resume (or a prior resume
failed allocation, leaving tx_frame NULL), CPU0 passes the state checks
under tx_lock and writes through the stale or NULL frame pointer before
handing it to thc_dma_write().  Loading idev->tx_frame after acquiring
tx_lock and serializing buffer reallocation under tx_lock prevents this.

[Severity: Medium]
Can an allocation failure in thc_dma_allocate() during thc_ipts_resume()
trigger a NULL pointer dereference in release_dma_buffers()?

thc_ipts_dma_start() enables THC_RXDMA2 and THC_TXDMA via
thc_dma_set_max_packet_sizes() while their config->prd_tbls pointers are
still NULL.  If thc_dma_allocate() fails on a channel, its rollback loop
only releases earlier channels, leaving the failing or subsequent
enabled channel in THC_DMA_ENABLED with prd_tbls =3D=3D NULL.
thc_ipts_resume() then calls thc_ipts_stop() -> thc_dma_release() ->
release_dma_buffers():

drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c:release_dma_buffers() {
    ...
	memset(config->prd_tbls, 0, prd_tbls_size);

	if (config->prd_tbls) {
		dma_free_coherent(dev->dev, prd_tbls_size, config->prd_tbls,
				  config->prd_tbls_dma_handle);
    ...
}

Calling memset() before the NULL check dereferences NULL on that
channel.  Separately, if setup_dma_buffers() fails because sgl_alloc()
returns nent > PRD_ENTRIES_NUM, it returns -ENOMEM without freeing that
scatterlist, leaking it because config->sgls_nent[i] is still 0.

[Severity: Medium]
Does thc_ipts_stop() leave the port unquiesced if thc_ipts_start() fails
in thc_ipts_touch_set()?

thc_ipts_start() calls thc_interrupt_quiesce(idev->thc, false) before
thc_ipts_touch_set(idev, true) and only advances idev->state to
THC_IPTS_CONFIG afterward.  If thc_ipts_touch_set() fails,
thc_ipts_resume() unwinds with thc_ipts_stop(), which skips
thc_interrupt_quiesce(idev->thc, true) because idev->state is still
THC_IPTS_RESET, leaving the external interrupt path unquiesced while
marking the port THC_IPTS_DOWN.

[Severity: Medium]
Can thc_ipts_start() unmask interrupts while shared-IRQ error recovery
is already queued or running?

At the end of thc_ipts_start(), idev->state is set to THC_IPTS_DMA
before thc_interrupt_enable(idev->thc, true) runs:

CPU0                              CPU1
thc_ipts_start()
  thc_ipts_dma_start()
  state =3D THC_IPTS_DMA
                                  <shared INTx>
                                  thc_ipts_hardirq()
                                    state >=3D THC_IPTS_DMA (true)
                                    return IRQ_WAKE_THREAD
                                  thc_ipts_thread()
                                    thc_interrupt_handler() (err)
                                    thc_ipts_request_recover()
  thc_interrupt_enable(..., true)   <-- unmasks during recovery

thc_ipts_thread() intentionally leaves the interrupt masked while
recover_work resets RxDMA2 (or permanently if thc_rxdma_reset() fails
and demotes idev->state to THC_IPTS_CONFIG).  The unconditional unmask
on CPU0 breaks that invariant and can trigger an unhandled
level-triggered IRQ storm.

[Severity: Medium]
On resume, can the post-unmask write of THC_IPTS_UP in thc_ipts_start()
overwrite THC_IPTS_CONFIG after a failed recovery?

Because idev->hid is already set during resume, thc_ipts_start() unmasks
interrupts and only then writes THC_IPTS_UP:

CPU0                              CPU1
thc_ipts_start()
  state =3D THC_IPTS_DMA
  thc_interrupt_enable(..., true)
                                  thc_ipts_thread()
                                    thc_ipts_request_recover()
                                  thc_ipts_recover()
                                    thc_rxdma_reset() fails
                                    state =3D THC_IPTS_CONFIG
                                    recover_state =3D RECOVER_STOPPED
  if (READ_ONCE(idev->hid))
    state =3D THC_IPTS_UP             <-- clobbers THC_IPTS_CONFIG

Once idev->state is clobbered back to THC_IPTS_UP while recover_state is
THC_IPTS_RECOVER_STOPPED, later thc_ipts_send() calls submit to the
masked engine and time out, and the next shared IRQ causes
thc_ipts_thread() to unmask the failed receive engine.  Setting
idev->state to READ_ONCE(idev->hid) ? THC_IPTS_UP : THC_IPTS_DMA before
unmasking avoids the overwrite.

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
Can an asserted level-triggered shared INTx line storm before
thc_ipts_resume_noirq() runs?

pci_pm_resume_noirq() calls pci_pm_default_resume_early() ->
pci_restore_state() before invoking thc_ipts_resume_noirq().  If another
device sharing the PCH INTx line holds IRQF_NO_SUSPEND,
suspend_device_irq() leaves the shared IRQ enabled across sleep.  If the
controller wakes with its interrupt asserted when PCI_COMMAND is
restored, thc_ipts_hardirq() sees idev->state =3D=3D THC_IPTS_DOWN and
returns IRQ_NONE without masking GBL_INT_EN, leaving the level-triggered
line asserted until the spurious IRQ detector disables the shared line.
Calling pci_intx(pci, 0) on suspend and re-enabling it after masking in
thc_ipts_resume_noirq() would avoid this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222083114.4-1-=
emfox@debian.org?part=3D5
