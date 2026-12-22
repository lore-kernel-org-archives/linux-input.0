Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929189;
	b=UYDltBtD2nDVoFLmnmLheVaWcOLVmGCHjjqizic2tvUo5C+SiHhM72X1ZnLriipj16e3
	 VwnaPQ0Fpo0icGb8xGKihN3PaOgbS4ALxrgndEnjDSufBbrgyLfRd4WVLmjKc1M2D13b1
	 ioxGKMt4ogJmai6tN73rbB4EoIAy1YGI9a5RdoMjsTnhJ6NlNEY+fWZTmKxWT9adp76mD
	 YkRUnLLgi8W00M47N3FwaKRb/Af+nW6a9Qhq7Jj4SQqqpNgee0T9SU3srLnRWunI7ueyH
	 kTs8UclZf4QvfUHB6K373Xt4uwrqSXChX43lDX04RJ0nUnlA8r3nUpNdffwfXlH1fRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h0LCacnnZbRq6OPqxIcHHrI+iCri49kkqvrHxXrnXCI=;
	b=mSm919mH/bgshifeVMm3KOA3ErV4qR4LsQqRACXhhM7omuVX14NBMUKYFIWU605IyMOC
	 u2XE7TFLQFRkbiVCagH0AZmlbVfZLlwrqwIp6N+P5Gz58mKzheKfsfMivUTCkCPfwRlwr
	 YNGCp8W6y74D9YKYRY+xaT/UtMxko5AP7MJ5l2OlbSzIkvwjewt78amWSRmcAovhDizPC
	 vMQQoAoSfrh2enTvrkmpoV9nzXNkIzkM1zcGKXFfMtfvMn9AOygdiyse6qQtYUW5qa0cA
	 jOzUlsDsZ1c7RTikVzXP+57maXpZgVnDdUH8MIsljnm5SK8wOvHQnjHVFmUObH0uF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGnypUzQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F50A606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 08:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGnypUzQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250E81F000D9;
	Tue, 22 Dec 2026 08:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929189;
	bh=h0LCacnnZbRq6OPqxIcHHrI+iCri49kkqvrHxXrnXCI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MGnypUzQwpP2LAx0YINkRolUYUvmkjul6JMh6P3UmocUxAQmJPnIuoq5Xm+7OzmbK
	 Xwm4qkzI0O0OolkPTyIMugeABTJI5QeiWhgSg+qBVIrgmbtWGlJPFcrBUBo6fpJdr5
	 0LTWYPke+G2s1EF/eSMqcGE1YJqMm/J7cLEYv0P5vfjtdlg2SA/JXcXKnx1GEpIlaz
	 rJDfv4tAOYVoUfnoRtcLiG2gtoxOxnZPmbyRsfy5n6uBeA6TSJ71AIE7MKHe4Vy2BR
	 BATUqiu/CaT3/uIV9j6wrXOyPbKqjkZc1KONCNpWZ80Wy0ixZsBPXiREpt8+EQraS8
	 h8PdougI6K91Q==
Message-ID: <sashiko-outbox-284017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 4/6] HID: intel-thc-hid: intel-ipts: Add the HID
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222083114.4-5-emfox@debian.org>
References: <20261222083114.4-1-emfox@debian.org>
 <20261222083114.4-5-emfox@debian.org>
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
Date: Tue, 22 Dec 2026 08:46:28 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] HID: intel-ipts: permanent GET_FEATURE lockout in
  thc_ipts_get_feature()
- [Medium] HID: intel-ipts: recover_seq/state read order race in
  thc_ipts_get_feature()
- [Medium] HID: intel-ipts: thc_ipts_stop() drops STOPPING without
  bumping recover_seq
- [Medium] HID: intel-ipts: thc_ipts_get_feature() resets state to IDLE
  on recovery
- [Medium] HID: intel-ipts: thc_ipts_send() caches tx_frame before
  locking tx_lock
- [Medium] HID: intel-ipts: thc_ipts_stop() sets STOPPED before
  synchronize_irq()
- [Medium] HID: intel-ipts: race between recover_state and tx_in_flight
  masks IRQs
- [Medium] HID: intel-ipts: buf_rx reuse mismatch overflows desc and
  feature buffers
- [Medium] HID: intel-ipts: unconditional THC_IPTS_UP write clobbers
  failed recovery
- [Medium] HID: intel-ipts: thc_ipts_recover() clears running state
  before IRQ unmask
- [Low] HID: intel-ipts: recovery wait timeout too short in
  thc_ipts_hid_parse()
- [Low] HID: intel-ipts: thc_ipts_stop() skips quiesce if touch_set
  fails
--

commit 6c7780f652d344e34c020ec51b57da49ed90b9b4
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Add the HID device

This commit registers the HID device for IPTS ports in probe, implements
the hid_ll_driver callbacks with report descriptor and feature report
handshakes, and preserves the HID device across port stop/start cycles.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/ipts-hid.c
> new file mode 100644
> index 0000000000000..d781e894303cc
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c

[ ... ]

> +		/* The controller ignores the eight byte argument. */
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
Is the 300 ms THC_IPTS_REQ_TIMEOUT_MS too short for waiting on recovery
to become idle here?

thc_ipts_recover() calls thc_rxdma_reset(), which calls
thc_interrupt_quiesce() twice, each polling hardware up to
THC_QUIESCE_EN_TIMEOUT_US (1 s).  Because a single expiry breaks out of
the entire retry loop, a slow but succeeding recovery during probe fails
thc_ipts_probe() with -ETIMEDOUT.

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
Can a race between recover_state and tx_in_flight in thc_ipts_send()
leave THC interrupts masked and cause a spurious -ETIMEDOUT here?

thc_ipts_send() checks idev->recover_state before populating tx_frame
and setting idev->tx_in_flight =3D true, with no memory barrier between
them:

CPU0 (thc_ipts_send)              CPU1 (thc_ipts_thread / recover)
lock(tx_lock)
read recover_state =3D=3D NONE
populate tx_frame
                                  thc_ipts_hardirq() masks IRQ
                                  thc_ipts_thread():
                                    recover_state =3D QUEUED
                                    read tx_in_flight =3D=3D false
                                    exit with IRQ still masked
                                  thc_ipts_recover():
                                    lock(tx_lock)  <-- blocks on CPU0
tx_in_flight =3D true
thc_dma_write()  <-- waits 1s for masked IRQ, returns -ETIMEDOUT

When called from thc_ipts_get_feature(), that spurious -ETIMEDOUT also
latches THC_IPTS_FEATURE_OFF and disables future feature reads until the
port restarts.  Setting tx_in_flight before reading recover_state with
paired smp_mb() barriers closes the window.

[ ... ]

> +	wait_event_timeout(idev->wq,
> +			   READ_ONCE(idev->feature_state) =3D=3D THC_IPTS_FEATURE_DONE ||
> +			   READ_ONCE(idev->recover_seq) !=3D seq ||
> +			   thc_ipts_recover_active(READ_ONCE(idev->recover_state)),
> +			   timeout);

[Severity: Medium]
Can thc_ipts_get_feature() miss a concurrent thc_ipts_stop() once
recover_state moves from THC_IPTS_RECOVER_STOPPING to
THC_IPTS_RECOVER_STOPPED?

thc_ipts_stop() transitions recover_state to STOPPED without
incrementing idev->recover_seq, and thc_ipts_recover_active(STOPPED) is
false:

CPU0 (thc_ipts_get_feature)       CPU1 (thc_ipts_stop)
thc_ipts_send(..., &seq)
                                  recover_state =3D STOPPING
                                  wake_up(&idev->wq)
                                  ...
                                  state =3D THC_IPTS_DOWN
                                  recover_state =3D STOPPED
wait_event_timeout(...)           (recover_seq unchanged)
  <-- misses stop, sleeps 300ms
read recover_seq =3D=3D seq
read recover_state =3D=3D STOPPED
feature_state =3D FEATURE_OFF       <-- spurious -ETIMEDOUT

During remove, a hidraw caller stalls for 300 ms while holding
minors_rwsem and blocking thc_ipts_hid_remove() -> hidraw_disconnect();
across sleep/resume, the stale waiter can also overwrite feature_state
to THC_IPTS_FEATURE_OFF.  Bumping recover_seq in thc_ipts_stop() and
checking idev->state < THC_IPTS_DMA avoids both.

> +
> +	mutex_lock(&idev->feature_lock);
> +	/* An answer that landed while the wait was expiring counts too. */
> +	if (READ_ONCE(idev->feature_state) !=3D THC_IPTS_FEATURE_DONE) {
> +		if (READ_ONCE(idev->recover_seq) !=3D seq ||
> +		    thc_ipts_recover_active(READ_ONCE(idev->recover_state)))
> +			ret =3D -EIO;
> +		else
> +			ret =3D -ETIMEDOUT;
> +
> +		WRITE_ONCE(idev->feature_state,
> +			   ret =3D=3D -ETIMEDOUT ? THC_IPTS_FEATURE_OFF :
> +					       THC_IPTS_FEATURE_IDLE);
> +		mutex_unlock(&idev->feature_lock);

[Severity: Medium]
Can reading recover_seq before recover_state here race with
thc_ipts_recover() completing and falsely latch THC_IPTS_FEATURE_OFF?

thc_ipts_recover() increments recover_seq first and then transitions
recover_state from RUNNING to STOPPED, which is the opposite order:

CPU0 (thc_ipts_get_feature)       CPU1 (thc_ipts_recover)
read recover_seq =3D=3D seq
                                  recover_seq++
                                  cmpxchg(recover_state,
                                          RUNNING -> STOPPED)
read recover_state =3D=3D STOPPED
feature_state =3D FEATURE_OFF       <-- spurious -ETIMEDOUT

Checking recover_state first with acquire/rmb ordering before reading
recover_seq prevents both checks from evaluating false across the
transition.

[Severity: Medium]
Can a single unsupported feature report ID or signal interruption
permanently disable all HID_REQ_GET_REPORT feature reads on the device?

Once THC_IPTS_FEATURE_OFF is latched, every later feature read returns
-EIO for all report IDs with no runtime recovery until thc_ipts_start()
runs again.  thc_ipts_hid_raw_request() passes arbitrary report numbers
from HIDIOCGFEATURE (or optional probes from drivers like
hid-multitouch) straight to thc_ipts_get_feature(), so one unsupported
report ID times out after 300 ms and shuts the channel permanently.

In addition, thc_dma_write() converts any signal interruption
(-ERESTARTSYS from wait_event_interruptible_timeout()) into -ETIMEDOUT:

drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c:thc_dma_write() {
    ...
	ret =3D wait_event_interruptible_timeout(dev->write_complete_wait, dev->wr=
ite_done, 1 * HZ);
	if (ret <=3D 0 || !dev->write_done) {
		dev_err_once(dev->dev, "timeout for waiting TxDMA completion\n");
		ret =3D -ETIMEDOUT;
		goto end;
	}
    ...
}

That causes the thc_ipts_send() error path in thc_ipts_get_feature() to
latch THC_IPTS_FEATURE_OFF on a normal signal, even overwriting
THC_IPTS_FEATURE_DONE if a reply already arrived.

[Severity: Medium]
Is it safe to reset idev->feature_state to THC_IPTS_FEATURE_IDLE when
aborting a transmitted feature request due to recovery?

thc_ipts_recover() only resets the host receive engine via
thc_rxdma_reset() and never resets the external touch controller with
thc_tic_reset().  Because the controller can still send its pending
THC_IPTS_RX_FEATURE reply after recovery re-arms RXDMA2, resetting
feature_state to IDLE lets the next feature read for the same report ID
consume stale data.

[ ... ]

> +	code =3D rtype =3D=3D HID_OUTPUT_REPORT ? THC_IPTS_TX_OUTPUT :
> +					    THC_IPTS_TX_SET_FEATURE;
> +
> +	ret =3D thc_ipts_send(idev, code, buf, len, NULL);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can thc_ipts_send() dereference a freed or NULL idev->tx_frame when a
HID raw_request() races with thc_ipts_start()?

thc_ipts_send() caches idev->tx_frame into a local variable before
acquiring idev->tx_lock, while thc_ipts_buf_alloc() frees and
reallocates idev->tx_frame without holding tx_lock when the controller
reports larger buffers across a restart:

CPU0 (raw_request)                CPU1 (thc_ipts_start)
thc_ipts_send():
  frame =3D idev->tx_frame
                                  thc_ipts_buf_alloc():
                                    kfree(idev->tx_frame)
                                    idev->tx_frame =3D kmalloc(...)
                                  state =3D THC_IPTS_UP
  lock(tx_lock)
  put_unaligned_le32(..., frame)  <-- use-after-free

Because idev->hid stays registered across stop/start, an unfreezable
kernel HID worker can hit this during resume.  Loading idev->tx_frame
under tx_lock after the state checks and holding tx_lock around buffer
replacement in thc_ipts_buf_alloc() closes the race.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> index b3b3992d035dc..04acafdb21c7b 100644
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
Can keeping buffers across thc_ipts_start() overflow idev->feature or
idev->desc if idev->max_rx grows within the same 4 KiB page?

In thc_ipts_buf_alloc(), idev->buf_rx stores round_up(idev->max_rx,
SZ_4K), but idev->desc and idev->feature are allocated with the
unrounded idev->max_rx:

drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c:thc_ipts_buf_alloc() {
    ...
	size_t rx =3D round_up(idev->max_rx, SZ_4K);

	if (idev->rx_frame) {
		if (rx <=3D idev->buf_rx && idev->max_tx <=3D idev->buf_tx)
			return 0;
    ...
	idev->desc =3D kmalloc(idev->max_rx, GFP_KERNEL);
	idev->feature =3D kmalloc(idev->max_rx, GFP_KERNEL);
    ...
}

If the controller reports a larger max_rx on restart that still fits
within idev->buf_rx, reallocation is skipped, and thc_ipts_feature() or
thc_ipts_descriptor() then clamps memcpy() against the larger updated
idev->max_rx, causing a heap buffer overflow.  Allocating desc and
feature with size rx avoids the mismatch.

[Severity: Low]
Does thc_ipts_stop() skip re-quiescing the port if
thc_ipts_touch_set(idev, true) fails during thc_ipts_start()?

thc_ipts_start() calls thc_interrupt_quiesce(idev->thc, false) while
idev->state is still THC_IPTS_RESET and only sets THC_IPTS_CONFIG after
thc_ipts_touch_set() succeeds.  On error unwind, thc_ipts_stop() gates
thc_interrupt_quiesce(idev->thc, true) on state >=3D THC_IPTS_CONFIG,
leaving the port unquiesced.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> index 8c419903bbbb6..3900514c4c898 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c

[ ... ]

> @@ -490,6 +491,16 @@ static int thc_ipts_probe(struct pci_dev *pci, const=
 struct pci_device_id *id)
>  		return ret;
>  	}
> =20
> +	/* The descriptor handshake needs the port, so the device goes last. */
> +	ret =3D thc_ipts_hid_add(idev);
> +	if (ret) {
> +		thc_ipts_stop(idev);
> +		thc_ipts_buf_free(idev);
> +		devm_free_irq(idev->dev, idev->irq, idev);
> +		return ret;
> +	}
> +	WRITE_ONCE(idev->state, THC_IPTS_UP);
> +

[Severity: Medium]
Can this unconditional WRITE_ONCE(idev->state, THC_IPTS_UP) (and the
matching one in thc_ipts_start()) overwrite a failed recovery downgrade?

Interrupts are already enabled during thc_ipts_hid_add() and before the
state write in thc_ipts_start():

CPU0 (thc_ipts_probe)             CPU1 (thc_ipts_recover)
thc_ipts_hid_add()
                                  thc_rxdma_reset() fails
                                  state =3D THC_IPTS_CONFIG
                                  recover_state =3D STOPPED
state =3D THC_IPTS_UP               <-- clobbers THC_IPTS_CONFIG

Clobbering THC_IPTS_CONFIG defeats the guard in thc_ipts_send() and the
IRQ handlers, letting thc_dma_write() run against zeroed PRD base
registers and letting shared IRQs re-enable interrupts on the failed
engine.  Setting the target state before thc_interrupt_enable() in
thc_ipts_start() and promoting THC_IPTS_DMA -> THC_IPTS_UP with
try_cmpxchg() here closes the race.

[Severity: Medium]
Can thc_ipts_recover() prematurely unmask the level-triggered port IRQ
when it clears THC_IPTS_RECOVER_RUNNING before calling
thc_interrupt_enable()?

On a shared legacy INTx line, another device's interrupt can fire right
after cmpxchg() publishes THC_IPTS_RECOVER_STOPPED:

CPU0 (thc_ipts_recover)           CPU1 (shared INTx)
cmpxchg(recover_state,
        RUNNING -> STOPPED)
                                  thc_ipts_hardirq() -> WAKE_THREAD
                                  thc_ipts_thread():
                                    error -> recover_state =3D QUEUED
                                    exit leaving IRQ masked
thc_interrupt_enable(..., true)   <-- unmasks level-triggered IRQ

Unmasking while thc_ipts_thread() is draining status registers or after
it intentionally left the port masked for a new queued recovery risks a
level-triggered interrupt storm.

> @@ -503,6 +514,7 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	struct thc_ipts *idev =3D pci_get_drvdata(pci);
> =20
>  	thc_ipts_stop(idev);
> +	thc_ipts_hid_remove(idev);
>  	thc_ipts_buf_free(idev);

[Severity: Medium]
Can thc_ipts_stop() allow idev->recover_work to be re-scheduled after
cancel_work_sync() and cause a use-after-free when thc_ipts_remove() or
the probe error path returns?

thc_ipts_stop() sets recover_state to THC_IPTS_RECOVER_STOPPED before
the final synchronize_irq(), and thc_ipts_request_recover() allows
transitioning STOPPED -> QUEUED:

CPU0 (thc_ipts_remove)            CPU1 (shared INTx)
thc_ipts_stop():
  recover_state =3D STOPPING
  cancel_work_sync(recover_work)
                                  thc_ipts_hardirq():
                                    state >=3D THC_IPTS_DMA
  thc_ipts_dma_stop()
  state =3D THC_IPTS_DOWN
  recover_state =3D STOPPED
                                    read recover_state =3D=3D STOPPED
                                    return IRQ_WAKE_THREAD
  synchronize_irq()               thc_ipts_thread():
                                    thc_ipts_request_recover()
                                      schedule_work(recover_work)
devm frees idev
                                  thc_ipts_recover()  <-- use-after-free

Keeping recover_state at THC_IPTS_RECOVER_STOPPING across the final
synchronize_irq() (or refusing STOPPED -> QUEUED in
thc_ipts_request_recover()) prevents recover_work from being re-queued.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222083114.4-1-=
emfox@debian.org?part=3D4
