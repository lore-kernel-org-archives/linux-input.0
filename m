Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987453;
	b=iVChWC4yln4OFNGU1vSKa3xzgd96uT7c+i9799v7iwU/hee1PvMu8XNqknOUU9wVWNXj
	 S0TyD/KB4FQN3brt2L7qtiH9ZykeEGxgGNwhEOLmTApyzyRloVQ6Mbvx6PJd6bVUUv+oo
	 LwLftmSmb7xpaogxDjJ0AEssw/UitGav4nz9pIt3QtH3v81UhWHJITKo25Oy45gFeAnyQ
	 VkL2LH509IBOlTllNCVBE49Gf2Ip/bJg+NPkm35qToHSIV228U7pbAw6lS2mH09BYrT2H
	 9fgi/VwhvCUM8KTGm0w5NewP3nfjzOfbb+drsD8NTb/dj557nHX4tgrv0pcPtfFM8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZqYaIh7R8CDnvLOs4wce/gJDog0ynkrkA8K4XyHCu80=;
	b=dIJnl2fN9lYF2vAOVx5fVVhjfO8Xm+2kPTNqP92A8ysC0ePEc+zOpDIk2hAWg1NqcEH7
	 B66TOkQ+4UhZqly5XMaab08FwNCHioXJj+qWy/koX7BnlnXyf3MD1uodX/RxueaKVzI2E
	 gNdxLsfxAHFPNP0tzlxg/HINcgXdWyUXufas/Eb+YENduBwXbXh6k+6/jqCE7B/rGIVLt
	 LbdBjHV9YfxweMVm9UaMHY4j2GX5mEbztp2AwydeMSEFyLf+Sa/Czy2mD/xEcSiBm1b4n
	 kpQQniPMEVqRQAL23m0DMEnjcEnayp4MZVjv2a+fLOvaafXpYepKwlRqgIPMNl6baEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G49+cfrn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412D5606A31D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 11:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G49+cfrn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A41A31F0092B;
	Fri, 11 Dec 2026 11:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987452;
	bh=ZqYaIh7R8CDnvLOs4wce/gJDog0ynkrkA8K4XyHCu80=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G49+cfrnQzJx9ZKvadGID/lG0d5jC125H+/DhoMua7WhYghUbYfiacz0lXc3vdlJZ
	 EevLYv6GszT2kee50TbcTxW8aLSa5yqvxtm8e6lge/vAF4tdmjTnuR9O3Lk6ggbLHv
	 s3yhLy2LWbNrC9JSieWI81pRHhRUO4zMCSsqnW1r+hYqhNWGYzsXtuQsg8r5qbDoEV
	 wVTFyKhsckDNdDb/zvMfGMSkQHzcykcA4GWMwD+LUtY52vvWok2UShwLUH13jhLY1Y
	 IzUaOFfgZt44w/bOhMHRNuH/wWIcZ6jNXMHCWHGYmgD8dXHqvRWVaP4OLJPR1/F2Ym
	 P1BLdXO1uI5Rg==
Message-ID: <sashiko-outbox-263232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 4/6] HID: intel-thc-hid: intel-ipts: Add the HID
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211091726.724817-4-emfox@debian.org>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-4-emfox@debian.org>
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
Date: Fri, 11 Dec 2026 11:10:52 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] HID: intel-ipts: thc_ipts_get_feature() misses feature_off on
  recovery
- [Medium] HID: intel-ipts: race between tx_in_flight and recovery/stop
  stalls TXDMA
- [Medium] HID: intel-ipts: unconditional THC_IPTS_UP write clobbers
  recovery failure
- [Medium] HID: intel-ipts: buf_rx reuse mismatch overflows desc and
  feature buffers
- [Medium] HID: intel-ipts: thc_ipts_recover() clears flags before
  unmasking IRQ
- [Medium] HID: intel-ipts: thc_ipts_send() reads tx_frame before
  locking tx_lock
- [Low] HID: intel-ipts: thc_ipts_stop() skips quiesce when touch_set
  fails
- [Low] HID: intel-ipts: commit message names non-existent
  port_start()/port_stop()
- [Low] HID: intel-ipts: recovery wait timeout too short in
  thc_ipts_hid_parse()
--

commit e394df19a0759161c4977fca5e53aa26d5564f8f
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Add the HID device

This commit adds the HID device and ll_driver callbacks for intel-ipts,
implements the report descriptor and feature report handshakes, and registe=
rs
the HID device during PCI probe rather than port start/stop.

> port_start() and port_stop() run on every system sleep; adding and removi=
ng
> the HID device there wasted work and destroyed the hidraw node each time.

[Severity: Low]
The commit message refers to port_start() and port_stop(), which do not exi=
st
in the driver.  The port lifecycle functions are thc_ipts_start() and
thc_ipts_stop().

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/ipts-hid.c
> new file mode 100644
> index 0000000000000..570a8396c7e15
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c

[ ... ]

> +static int thc_ipts_hid_parse(struct hid_device *hdev)
> +{
> +	unsigned long timeout =3D msecs_to_jiffies(THC_IPTS_REQ_TIMEOUT_MS);

[ ... ]

> +		/*
> +		 * Both dropped the frame: try again.
> +		 */
> +		if (ret =3D=3D -EAGAIN || ret =3D=3D -ETIMEDOUT) {
> +			if (++retries > THC_IPTS_REQ_TRIES ||
> +			    !wait_event_timeout(idev->wq,
> +						thc_ipts_idle(idev), timeout))
> +				break;
> +			continue;
> +		}

[Severity: Low]
Is THC_IPTS_REQ_TIMEOUT_MS (300 ms) long enough to wait for thc_ipts_idle()?

thc_ipts_idle() stays false until thc_ipts_recover() finishes
thc_rxdma_reset(), which polls hardware interrupt quiesce for up to 1000 ms
(THC_QUIESCE_EN_TIMEOUT_US) and RxDMA drain for up to 500 ms per channel
(THC_RXDMA_DRAIN_US_TIMEOUT).  A single 300 ms timeout here breaks out of t=
he
entire retry loop and fails probe with -ETIMEDOUT even when recovery would
have succeeded.

[ ... ]

> +static int thc_ipts_get_feature(struct thc_ipts *idev, unsigned char rep=
ortnum,
> +				u8 *buf, size_t len)

[ ... ]

> +	ret =3D thc_ipts_send(idev, THC_IPTS_TX_GET_FEATURE, &reportnum, 1, &se=
q);
> +	if (ret) {
> +		mutex_lock(&idev->feature_lock);
> +		idev->feature_pending =3D false;
> +
> +		/*
> +		 * The frame may be out there: its answer cannot be told apart.
> +		 */
> +		if (ret =3D=3D -ETIMEDOUT)
> +			WRITE_ONCE(idev->feature_off, true);
> +		mutex_unlock(&idev->feature_lock);

[Severity: Medium]
Can a race between tx_in_flight in thc_ipts_send() and recovery (or
thc_ipts_stop()) leave global THC interrupts masked and force a spurious
-ETIMEDOUT here?

CPU0                                CPU1
thc_ipts_send()
  mutex_lock(&idev->tx_lock)
  check stopping =3D=3D false
  check recover_pending =3D=3D false
                                    thc_ipts_hardirq()
                                      thc_interrupt_enable(thc, false)
                                    thc_ipts_thread()
                                      recover_pending =3D true
                                      schedule_work(&recover_work)
                                      tx_in_flight =3D=3D false -> stay mas=
ked
  WRITE_ONCE(tx_in_flight, true)
  thc_dma_write()                   thc_ipts_recover()
    wait_event_timeout(...)           mutex_lock(&idev->tx_lock) <-- blocks
    <-- 1s -ETIMEDOUT

Because global interrupts remain masked while thc_ipts_recover() waits on
tx_lock, thc_dma_write() never receives its TxDMA completion interrupt.  Wh=
en
called from thc_ipts_get_feature(), that spurious -ETIMEDOUT sets
idev->feature_off =3D true and permanently disables GET_FEATURE until a full
port restart.  Setting tx_in_flight before checking recover_pending and
stopping (with paired smp_mb() barriers on both sides) closes the window.

[ ... ]

> +	if (!idev->feature_done) {
> +		/*
> +		 * A reset dropped whatever was queued: nothing to wait for.
> +		 */
> +		if (READ_ONCE(idev->recover_seq) !=3D seq ||
> +		    READ_ONCE(idev->recover_pending) ||
> +		    READ_ONCE(idev->recovering) ||
> +		    READ_ONCE(idev->stopping))
> +			ret =3D -EIO;
> +		else
> +			ret =3D -ETIMEDOUT;
> +
> +		idev->feature_pending =3D false;
> +		/*
> +		 * Only a timeout leaves a frame out there.
> +		 */
> +		if (ret =3D=3D -ETIMEDOUT)
> +			WRITE_ONCE(idev->feature_off, true);

[Severity: Medium]
Should idev->feature_off also be set when an in-flight GET_FEATURE wait is
aborted by RxDMA recovery?

thc_ipts_recover() only calls thc_rxdma_reset(), which resets the host THC
DMA rings and does not call thc_tic_reset() on the touch controller.  If the
unreset controller delivers the delayed THC_IPTS_RX_FEATURE reply after
recovery unquiesces interrupts, the next thc_ipts_get_feature() call for the
same report ID can consume stale data and desynchronize the channel.

[ ... ]

> +static int thc_ipts_hid_raw_request(struct hid_device *hdev,
> +				    unsigned char reportnum, __u8 *buf,
> +				    size_t len, unsigned char rtype,
> +				    int reqtype)

[ ... ]

> +	ret =3D thc_ipts_send(idev, code, buf, len, NULL);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can thc_ipts_send() write through a freed or NULL tx_frame pointer when a
raw_request races with buffer reallocation across system sleep?

thc_ipts_send() loads u8 *frame =3D idev->tx_frame before acquiring tx_lock=
 and
checking stopping or state < THC_IPTS_DMA.  Because the HID device stays
registered across suspend/resume (wired up in commit "HID: intel-thc-hid:
intel-ipts: Handle system sleep"), an unfreezable system_wq caller such as
hidinput_led_worker() can cache the old tx_frame before thc_ipts_buf_alloc()
replaces it without holding tx_lock:

CPU0                                CPU1
hidinput_led_worker()
  thc_ipts_hid_raw_request()
    thc_ipts_send()
      frame =3D idev->tx_frame
                                    thc_ipts_start()
                                      thc_ipts_buf_alloc()
                                        thc_ipts_buf_free()  /* frees old */
                                        idev->tx_frame =3D kmalloc(...)
                                      state =3D THC_IPTS_UP
      mutex_lock(&idev->tx_lock)
      put_unaligned_le32(..., frame)  <-- use-after-free

Loading idev->tx_frame under tx_lock after the state checks and serializing
buffer replacement in thc_ipts_buf_alloc() with tx_lock avoids the stale
pointer.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> index 2ee43c6302811..462ef8d67b7a2 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -377,6 +377,10 @@ int thc_ipts_start(struct thc_ipts *idev)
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
Can setting idev->state to THC_IPTS_UP after thc_interrupt_enable(idev->thc,
true) overwrite a failed recovery state?

Both this write in thc_ipts_start() and the unconditional WRITE_ONCE(
idev->state, THC_IPTS_UP) after thc_ipts_hid_add() in thc_ipts_probe() run
while interrupts are already enabled.  If thc_ipts_recover() fails
thc_rxdma_reset() in that window, it zeroes the hardware PRD base registers
(via thc_dma_unconfigure()) and drops idev->state to THC_IPTS_CONFIG so lat=
er
sends fail fast with -ENODEV.  Clobbering state back to THC_IPTS_UP lets
subsequent thc_ipts_send() calls submit TxDMA to an unconfigured engine and
lets shared interrupts unmask the broken port.

Setting THC_IPTS_UP before thc_interrupt_enable() in thc_ipts_start() and
promoting state only from THC_IPTS_DMA (for example via try_cmpxchg()) in
thc_ipts_probe() preserves a failed recovery state.

[Severity: Low]
Does thc_ipts_stop() skip thc_interrupt_quiesce(idev->thc, true) if
thc_ipts_touch_set(idev, true) fails in thc_ipts_start()?

thc_ipts_start() calls thc_interrupt_quiesce(idev->thc, false) while
idev->state is still THC_IPTS_RESET and only advances state to
THC_IPTS_CONFIG after thc_ipts_touch_set() succeeds.  When touch_set fails,
the unwind call to thc_ipts_stop() checks state >=3D THC_IPTS_CONFIG and le=
aves
the port unquiesced.

[Severity: Medium]
Can the buffer reuse check in thc_ipts_buf_alloc() lead to a heap buffer
overflow in thc_ipts_feature() or thc_ipts_descriptor() on a subsequent
thc_ipts_start()?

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
	idev->buf_rx =3D rx;
    ...
}

idev->buf_rx records the 4 KiB-rounded size while idev->desc and
idev->feature are allocated with the unrounded idev->max_rx.  If a controll=
er
reports a larger max_rx within the same 4 KiB page across a restart,
thc_ipts_buf_alloc() skips reallocation, and thc_ipts_feature() (or
thc_ipts_descriptor()) then clamps its memcpy() to the new idev->max_rx,
writing past the end of the smaller allocation.  Allocating desc and feature
with size rx matches idev->buf_rx.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> index c45189636f32f..271b12bbbe7fd 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c

[ ... ]

> @@ -480,6 +491,7 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	struct thc_ipts *idev =3D pci_get_drvdata(pci);
> =20
>  	thc_ipts_stop(idev);
> +	thc_ipts_hid_remove(idev);
>  	thc_ipts_buf_free(idev);

[Severity: Medium]
Can clearing recover_pending and recovering before unmasking interrupts in
thc_ipts_recover() race with thc_ipts_stop() or a shared INTx interrupt?

CPU0                        CPU1                        CPU2
thc_ipts_recover()
  recover_pending =3D false
  recovering =3D false
  wake_up(&idev->wq)
                            thc_ipts_send()
                              mutex_lock(&tx_lock)
                              tx_in_flight =3D true
                              thc_dma_write()
                                                        thc_ipts_stop()
                                                          stopping =3D true
                                                          mutex_lock(&tx_lo=
ck)
  if (!stopping)  /* false */
    /* skips unmask */        <-- 1s -ETIMEDOUT           <-- stalls 1s

Separately, on a shared INTx line, another device firing after
recovering =3D false can wake thc_ipts_thread(), allowing thc_ipts_recover(=
) to
call thc_interrupt_enable(idev->thc, true) while the thread is still draini=
ng
status registers or after it deliberately left interrupts masked for a new
error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796968819.gi=
t.emfox@debian.org?part=3D4
