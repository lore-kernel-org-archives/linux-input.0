Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680744;
	b=LenYWzGQtSMexTb8mxjHCGRLTVUIyVGoZL/sB2t/XldOJOjyGlm7mNf/UqNynIaa55xb
	 9XsyBfOJMIAkcSZolBZCyqCCve8fsedN4fgpwXfvsk0CsPGVVcQkhyl9yirqeDoKGMUs0
	 qcWSBTipNpK9zLokBaCPC8jFew0xR/2VbCRd07i4HVRLlhlufkSQczdOXKaWFamGaafon
	 I4yKQFqK6VmaMFf5lz9BQFb84XDXTuHEhTF5RipMwnxCFKW+4xqCy9ifrbTb44gCx59nX
	 zcl6+VZvt3M/KeW6HKfsgMn9YM9axxqhIu4rvxfp2z8Y9lST+y00Wn/aFwRWupcPogA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=43fOW163u4cvCr9+w+qEZVeovjIapg18ypV3GWEOb0A=;
	b=cMY3lsB8YOyhnWQmiH548pSS6I0chNpn9akbcjciPiOsq3GJoo1vsxQPPsybyznQHiW4
	 czFVstUJSKJ+Q276R5slZNldjHDvDShKvKPC1coqdmK2Nap0uZtMxYuuAEAkWOHLHuTzc
	 zgfjA8IL/2r5CeM9PTftM0Wl9VJEZxM1h9tRvvx3SrKfsMvEfN1+SyPkCTGbYZxOdPqoN
	 TXuAWjqHZfUo/MhYn7DPxrw+lV0aI1SImtm9/urhpIMP3D/Ny93Kmg1PEi4vJqtH3bkLB
	 cWrAqDEBPxiEGPT5ptB/0Kkic+UW+z6Smqvi3Ko3Bsv2BJel99TuAodGsNSPitrzvbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkW9t8+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4425E606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 11:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkW9t8+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECC951F000D9;
	Sat, 19 Dec 2026 11:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680744;
	bh=43fOW163u4cvCr9+w+qEZVeovjIapg18ypV3GWEOb0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EkW9t8+UDzW3peepKSPoiLimnw2fB8ldR3Q3ynzaM3DUcbuBSWaouEY9qN2j6tvr8
	 JsNTV0reV5OTkxH1o8xKXC+Ye30RWZUQmV+2rvyfdUSJrY9NygBo5I2TmYBftCW8Yg
	 jMFFULAlIyoI25IC/i7dOfqtufj8fEPPNLZ9RxRdBCJ7IMjOdd5iyERtTRxUnCmw7k
	 5lXtdyYGh4hxD0J8BelVx0fJKbATZCkCn1QlJHxuC+iz4LdOl8QzL7hGmkzoxLl3lU
	 2Cut7FPZ10X13yh3hMxmN1NeilJrzwvRwnYMwAGpoEMppKnLdZZ5iz6xb0m1HtyBzY
	 Dvh6MvlkNsqyA==
Message-ID: <sashiko-outbox-279415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 4/6] HID: intel-thc-hid: intel-ipts: Add the HID
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261219112741.11-5-emfox@debian.org>
References: <20261219112741.11-1-emfox@debian.org>
 <20261219112741.11-5-emfox@debian.org>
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
Date: Sat, 19 Dec 2026 11:45:43 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] HID: intel-ipts: thc_ipts_get_feature() permanently locks out
  GET_FEATURE
- [Medium] HID: intel-ipts: thc_ipts_get_feature() resets state to IDLE
  on recovery
- [Medium] HID: intel-ipts: race between recover_state and tx_in_flight
  masks IRQs
- [Medium] HID: intel-ipts: thc_ipts_send() reads tx_frame before
  locking tx_lock
- [Medium] HID: intel-ipts: unconditional THC_IPTS_UP write clobbers
  recovery failure
- [Medium] HID: intel-ipts: buf_rx reuse mismatch overflows desc and
  feature buffers
- [Medium] HID: intel-ipts: thc_ipts_recover() clears flags before
  unmasking IRQ
- [Low] HID: intel-ipts: commit message names nonexistent
  port_start()/port_stop()
- [Low] HID: intel-ipts: thc_ipts_stop() skips quiesce if touch_set
  fails
- [Low] HID: intel-ipts: recovery wait timeout too short in
  thc_ipts_hid_parse()
--

commit ad411890a106d0db8eea0d3c900beb421a3b945f
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Add the HID device

This commit implements the HID transport callbacks and report descriptor
and feature report handshakes for intel-ipts, and registers the HID device
during PCI probe.

> port_start() and port_stop() run on every system sleep; adding and removi=
ng
> the HID device there wasted work and destroyed the hidraw node each time.

[Severity: Low]
Are these function names and sleep claims accurate?  There are no
port_start() or port_stop() functions in this driver; the port lifecycle
helpers are thc_ipts_start() and thc_ipts_stop(), and thc_ipts_driver does
not have PM sleep callbacks at this commit.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/ipts-hid.c
> new file mode 100644
> index 0000000000000..b3df7b4484916
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c
> @@ -0,0 +1,267 @@

[ ... ]

> +		ret =3D thc_ipts_send(idev, THC_IPTS_TX_GET_DESC, &zero,
> +				    sizeof(zero), NULL);
> +		if (ret =3D=3D -EAGAIN || ret =3D=3D -ETIMEDOUT) {
> +			if (++retries > THC_IPTS_REQ_TRIES ||
> +			    !wait_event_timeout(idev->wq,
> +						thc_ipts_idle(idev), timeout))
> +				break;
> +			continue;
> +		}

[Severity: Low]
Is the 300 ms THC_IPTS_REQ_TIMEOUT_MS wait long enough to wait for
thc_ipts_recover() to finish?

thc_ipts_recover() runs thc_rxdma_reset(), which calls
thc_interrupt_quiesce() twice with a 1000 ms timeout each
(THC_QUIESCE_EN_TIMEOUT_US).  If recovery takes longer than 300 ms during
probe, wait_event_timeout() expires and breaks out of the entire retry loop
on the first attempt, failing thc_ipts_probe() with -ETIMEDOUT.

[ ... ]

> +	ret =3D thc_ipts_send(idev, THC_IPTS_TX_GET_FEATURE, &reportnum, 1, &se=
q);
> +	if (ret) {
> +		mutex_lock(&idev->feature_lock);
> +		WRITE_ONCE(idev->feature_state,
> +			   ret =3D=3D -ETIMEDOUT ? THC_IPTS_FEATURE_OFF :
> +					       THC_IPTS_FEATURE_IDLE);
> +		mutex_unlock(&idev->feature_lock);

[Severity: Medium]
Can a race between recover_state and tx_in_flight in thc_ipts_send() vs
thc_ipts_thread() leave interrupts masked while thc_dma_write() waits for
completion?

In thc_ipts_send(), recover_state is checked before tx_in_flight is set to
true and without a barrier between the store and load:

CPU0 (thc_ipts_send)              CPU1 (thc_ipts_thread)
mutex_lock(&idev->tx_lock)
check recover_state (clear)
                                  thc_ipts_request_recover()
                                    set THC_IPTS_RECOVER_PENDING
                                  READ_ONCE(idev->tx_in_flight) =3D=3D false
                                  skip thc_interrupt_enable(true)
WRITE_ONCE(tx_in_flight, true)
thc_dma_write()
  wait for TxDMA IRQ              <-- stalls 1s (-ETIMEDOUT)

Meanwhile thc_ipts_recover() blocks on idev->tx_lock, so nothing unmasks
interrupts until thc_dma_write() times out after 1 second.  When called from
thc_ipts_get_feature(), that spurious -ETIMEDOUT latches
THC_IPTS_FEATURE_OFF and permanently breaks GET_FEATURE until a full port
restart.  Setting tx_in_flight before checking recover_state with paired
smp_mb() barriers on both sides (and clearing it on early error returns)
would close the window.

[ ... ]

> +	mutex_lock(&idev->feature_lock);
> +	/* An answer that landed while the wait was expiring counts too. */
> +	if (READ_ONCE(idev->feature_state) !=3D THC_IPTS_FEATURE_DONE) {
> +		if (READ_ONCE(idev->recover_seq) !=3D seq ||
> +		    test_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state) ||
> +		    test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state) ||
> +		    test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state))
> +			ret =3D -EIO;
> +		else
> +			ret =3D -ETIMEDOUT;
> +
> +		WRITE_ONCE(idev->feature_state,
> +			   ret =3D=3D -ETIMEDOUT ? THC_IPTS_FEATURE_OFF :
> +					       THC_IPTS_FEATURE_IDLE);
> +		mutex_unlock(&idev->feature_lock);

[Severity: Medium]
Can a signal or a single unsupported HIDIOCGFEATURE query permanently lock
out all subsequent GET_FEATURE requests?

Once idev->feature_state is set to THC_IPTS_FEATURE_OFF, nothing clears it
at runtime until thc_ipts_start() runs again, so every later GET_FEATURE
fails with -EIO.  This is triggered both when querying an unsupported report
ID (exceeding the 300 ms wait) and when a signal interrupts
wait_event_interruptible_timeout() in thc_dma_write(), which converts
-ERESTARTSYS into -ETIMEDOUT:

drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c:thc_dma_write() {
	ret =3D wait_event_interruptible_timeout(dev->write_complete_wait, dev->wr=
ite_done, 1 * HZ);
	if (ret <=3D 0 || !dev->write_done) {
		dev_err_once(dev->dev, "timeout for waiting TxDMA completion\n");
		ret =3D -ETIMEDOUT;
		goto end;
	}
}

In the thc_ipts_send() error path, writing THC_IPTS_FEATURE_OFF
unconditionally can even overwrite THC_IPTS_FEATURE_DONE if the reply
already arrived while the TxDMA wait was interrupted.

[Severity: Medium]
Does resetting idev->feature_state to THC_IPTS_FEATURE_IDLE on recovery
allow a delayed reply to desynchronize the next GET_FEATURE request?

thc_ipts_recover() only calls thc_rxdma_reset(), which reconfigures the
host DMA rings without resetting the external touch controller via
thc_tic_reset().  Because the controller is not reset, its pending
THC_IPTS_RX_FEATURE reply can still arrive after recovery and be matched by
thc_ipts_feature() against a subsequent GET_FEATURE call for the same
report ID, returning stale data.

[ ... ]

> +	code =3D rtype =3D=3D HID_OUTPUT_REPORT ? THC_IPTS_TX_OUTPUT :
> +					    THC_IPTS_TX_SET_FEATURE;
> +
> +	ret =3D thc_ipts_send(idev, code, buf, len, NULL);
> +	if (ret)
> +		return ret;
> +
> +	return (int)len;

[Severity: Medium]
Can thc_ipts_send() write to a freed or NULL tx_frame across a port restart
or resume?

thc_ipts_send() caches idev->tx_frame into a local variable before taking
idev->tx_lock and checking port state, while thc_ipts_buf_alloc() frees and
reallocates idev->tx_frame during thc_ipts_start() without holding
idev->tx_lock:

CPU0 (HID worker)                 CPU1 (thc_ipts_start)
thc_ipts_send()
  frame =3D idev->tx_frame
                                  thc_ipts_buf_alloc()
                                    kfree(idev->tx_frame)
                                    idev->tx_frame =3D kmalloc(...)
                                  idev->state =3D THC_IPTS_UP
  mutex_lock(&idev->tx_lock)
  put_unaligned_le32(..., frame)  <-- use-after-free

Because idev->hid stays registered across resume, unfreezable kernel workers
such as hidinput_led_worker() can enter thc_ipts_hid_raw_request() during
reallocation.  Reading idev->tx_frame only after acquiring idev->tx_lock and
passing the state checks, and serializing buffer replacement under
idev->tx_lock, would prevent the use-after-free.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> index f01a626a50588..b5f28f48068a7 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -374,6 +374,10 @@ int thc_ipts_start(struct thc_ipts *idev)
> =20
>  	thc_interrupt_enable(idev->thc, true);
> =20
> +	/* A resume starts the port again, the HID device is still there. */
> +	if (READ_ONCE(idev->hid))
> +		WRITE_ONCE(idev->state, THC_IPTS_UP);
> +
>  	return 0;
>  }

[Severity: Medium]
Can this unconditional WRITE_ONCE(idev->state, THC_IPTS_UP) here and in
thc_ipts_probe() clobber a failed recovery downgrade to THC_IPTS_CONFIG?

Interrupts are already enabled before this write (and throughout
thc_ipts_hid_add() in thc_ipts_probe()).  If a transfer error triggers
thc_ipts_recover() and thc_rxdma_reset() fails, recovery sets idev->state
to THC_IPTS_CONFIG and leaves interrupts masked so thc_ipts_send() returns
-ENODEV and thc_ipts_thread() does not re-enable interrupts.  Overwriting
idev->state back to THC_IPTS_UP defeats those checks and lets subsequent
thc_ipts_send() calls submit TxDMA transfers against an unconfigured DMA
engine whose PRD base registers were zeroed by thc_dma_unconfigure().

Setting the target state before thc_interrupt_enable() in thc_ipts_start()
and updating THC_IPTS_DMA to THC_IPTS_UP conditionally (for example with
try_cmpxchg) in thc_ipts_probe() would preserve a recovery failure.

[Severity: Medium]
Can retaining buffers across thc_ipts_start() overflow idev->feature or
idev->desc if max_rx grows within the same 4 KiB page?

In thc_ipts_buf_alloc(), idev->buf_rx stores round_up(idev->max_rx, SZ_4K),
while idev->desc and idev->feature are allocated with unrounded
idev->max_rx:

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

If the controller reports a larger max_rx on restart that still rounds to
the same 4 KiB multiple, reallocation is skipped, and thc_ipts_feature()
and thc_ipts_descriptor() clamp their memcpy() against the new larger
idev->max_rx, causing a slab out-of-bounds write.  Allocating idev->desc
and idev->feature with size rx (or tracking their unrounded capacity) would
avoid the mismatch.

[Severity: Low]
Does thc_ipts_stop() skip re-quiescing the port if thc_ipts_touch_set()
fails inside thc_ipts_start()?

thc_ipts_start() calls thc_interrupt_quiesce(idev->thc, false) while
idev->state is still THC_IPTS_RESET and only advances idev->state to
THC_IPTS_CONFIG after thc_ipts_touch_set(idev, true) succeeds.  If
thc_ipts_touch_set() fails, the error-unwind call to thc_ipts_stop() gates
thc_interrupt_quiesce(idev->thc, true) on state >=3D THC_IPTS_CONFIG and
leaves the port unquiesced.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> index 0a776291f113e..8bcec19acfa98 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c

[ ... ]

> @@ -475,6 +486,7 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	struct thc_ipts *idev =3D pci_get_drvdata(pci);
> =20
>  	thc_ipts_stop(idev);
> +	thc_ipts_hid_remove(idev);
>  	thc_ipts_buf_free(idev);
> =20
>  	/* Free the handler before the vector goes. */

[Severity: Medium]
Can clearing the recovery flags before unmasking interrupts in
thc_ipts_recover() cause a 1-second teardown stall or prematurely unmask a
shared INTx interrupt?

thc_ipts_recover() clears THC_IPTS_RECOVER_PENDING and
THC_IPTS_RECOVER_RUNNING and wakes idev->wq while interrupts are still
masked, then skips thc_interrupt_enable(idev->thc, true) if
THC_IPTS_RECOVER_STOPPING is set:

CPU0 (thc_ipts_recover)           CPU1 (send / stop)
clear RECOVER_PENDING, RUNNING
wake_up(&idev->wq)
                                  thc_ipts_send()
                                    mutex_lock(&idev->tx_lock)
                                    tx_in_flight =3D true
                                    thc_dma_write()  <-- waits 1s
                                  thc_ipts_stop()
                                    set RECOVER_STOPPING
                                    mutex_lock(&idev->tx_lock)
test RECOVER_STOPPING =3D=3D true
skip thc_interrupt_enable(true)   <-- IRQ stays masked

Both thc_dma_write() and thc_ipts_stop() then stall until the 1-second
TxDMA timeout.  In addition, on a shared INTx line, clearing
THC_IPTS_RECOVER_RUNNING before unmasking allows thc_ipts_hardirq() to wake
thc_ipts_thread() and lets thc_ipts_recover() re-enable interrupts while
thc_ipts_thread() is draining status registers or after it intentionally
left the port masked for a new error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219112741.11-1=
-emfox@debian.org?part=3D4
