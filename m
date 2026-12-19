Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680678;
	b=GUFHcJ+gDO/xhUsiYxQCacK9hIiCcM+NU15S3HNIySzwwmajNInqNSE8ZsBVoaXJ4Ri7
	 5Y0q0Wt6q9bhR9eZQTFURAek72GT9SOnIQclTpGKLAAMGHjbmbf0qyprbWse5a3EdWc7I
	 5bvKSHRRIRb5Edndl+T7OIHpO1JulMy3xCv0ZmJCEI+z4p0LurgQMHtu9IAXtO50VS9DT
	 4K/jolmk1ZHccCN8VgBkz+nvBGAx1GIfMXQLQDAsN4LD2dosOP9+3C7UeTL9KIFqZQNXg
	 9ZT9Zjq+4WH8ARSz+GqA2HYi22JPbRorNPYcg/7YB4RWdut8gWSOEhZW2c6lXIObr4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EV6p7cStnWakacSIAjbsGHRjdiLeU6pPJT7xJKpWQ2A=;
	b=EWNPsouMYxh1iFIt3pWtjR64WWowSs0S/x8Irx9TYhQHi9OsZRU6iYQ/UlQ6O5iMqhO5
	 LWJSEgx8gxunnv9WO7x0BEP8GRMQ13BCN6SI60GOsfE5lIPTc0Az+8QYWHeJAAyhsqCQ1
	 hMdnhNL3TyIFV8K4uYEmFVFe4L00Od6yx/cx5dVd1b+WuqKgDLikmRbRvdmpHAxEjtxeD
	 b5YyI6yYi56WYfOHgUJQvQoPu6k8CDGylihVn1cECsLg8KX9zjVhYkgDh9mgDCj46oEIK
	 sRqEHt1jco4AkH+mec8roSK1scNmQ9f+M2L0YBJjHr9ITWXibC+kzUzdXsf3/xAq8XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hODIrgw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F73606A337
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 11:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hODIrgw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDE6B1F000DA;
	Sat, 19 Dec 2026 11:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680678;
	bh=EV6p7cStnWakacSIAjbsGHRjdiLeU6pPJT7xJKpWQ2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hODIrgw0iVTyjYZXxOrF7W86RH+QSjGIlfh/ctf39LO8kTePj0aQ2dsAaauR9YVWn
	 4XPxOcKujI2ufwag7w3sQhtV74QakC3J98XtArJuC4w+GZcvECOie62IIdGitVues7
	 ynwNJiCVNYsnjkAH67vL8WQze4DGOV2EpibbZxnCgCCHm1a9sMG0wTf+JQ08xIlQ+2
	 g3nL+RSSLQcBtwpF+Kms+e9y7SnzbarEEwAnYkwa4ioeVOz6aT4HOadjI2dT2DdCTD
	 WqW7DFfImbfupQnADGtRq17X+obtahtjOLrKteLmbvvLX/hfa5WvGA6ray0dLLASsC
	 XCc1k+yMDAlog==
Message-ID: <sashiko-outbox-279414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 6/6] HID: intel-thc-hid: intel-ipts: Document the
 IPTS mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261219112741.11-7-emfox@debian.org>
References: <20261219112741.11-1-emfox@debian.org>
 <20261219112741.11-7-emfox@debian.org>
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
Date: Sat, 19 Dec 2026 11:44:37 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] HID: intel-ipts: heap overflow when max_rx grows within 4 KiB
  page on resume
- [Medium] HID: intel-ipts: port left unquiesced if thc_ipts_touch_set()
  fails
- [Medium] HID: intel-ipts: THC_IPTS_UP write can clobber
  failed-recovery state
- [Medium] HID: intel-ipts: tx_in_flight race leaves IRQ masked in
  thc_ipts_send()
- [Medium] HID: intel-ipts: thc_ipts_recover() clears flags before
  unmasking IRQ
- [Medium] HID: intel-ipts: stale idev->tx_frame load in thc_ipts_send()
  on realloc
--

commit 62b91056c46e370cd137940017155b50a5b66efa
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Document the IPTS mode

This commit updates Documentation/hid/intel-thc-hid.rst to document the
Intel Precise Touch and Stylus (IPTS) mode, covering the configuration
block, frame layout, data window, enabling order, and driver structure.

> diff --git a/Documentation/hid/intel-thc-hid.rst b/Documentation/hid/inte=
l-thc-hid.rst
> index 8b378c57b5aac..5805bab13501d 100644
> --- a/Documentation/hid/intel-thc-hid.rst
> +++ b/Documentation/hid/intel-thc-hid.rst

[ ... ]

> @@ -590,7 +594,161 @@ To debug THC, event tracing mechanism is used. To e=
nable debug logs::

[ ... ]

> +Bring-up is one sequence: quiesce the data path, select the port, program
> +the bulk data window, stop and release stale DMA tables, start with the =
slow
> +SPI timing, switch the interrupt trigger to edge, pulse the controller r=
eset,
> +read the configuration block, apply the timing it reports, release the p=
ort
> +from quiesce, enable the touch engine, configure THC's device-interrupt =
type,
> +configure and arm the DMA engines, and enable the interrupt.

[Severity: Medium]
Can a thc_ipts_touch_set() failure in thc_ipts_start() leave the port
unquiesced after teardown?

In drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c:thc_ipts_start(),
thc_interrupt_quiesce(idev->thc, false) runs before thc_ipts_touch_set(idev,
true), while idev->state stays THC_IPTS_RESET until thc_ipts_touch_set()
succeeds.  On error, callers unwind through thc_ipts_stop(), which gates
thc_interrupt_quiesce(idev->thc, true) on READ_ONCE(idev->state) >=3D
THC_IPTS_CONFIG, so the port is never re-quiesced.

Re-quiescing on the error path of thc_ipts_touch_set() (or tracking the
unquiesced state before enabling the touch engine) would keep teardown
balanced.

> +The frame buffers are sized from the configuration block and allocated o=
nce,
> +so a start after a resume reuses them instead of allocating again; a sta=
rt
> +that reports larger sizes, which is not expected, replaces them.  The HID
> +device is registered once, from probe and after the port is up, because =
the
> +descriptor handshake runs over the DMA engines.

[Severity: Medium]
Can thc_ipts_feature() overflow idev->feature when max_rx grows within the
same 4 KiB page across resume?

In drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c:thc_ipts_buf_alloc(),
idev->buf_rx records rx =3D round_up(idev->max_rx, SZ_4K), while idev->desc
and idev->feature are allocated with the unrounded idev->max_rx:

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

If the controller reports a larger max_rx on resume that stays within
idev->buf_rx (for example, 2048 growing to 3072), thc_ipts_buf_alloc()
skips reallocation, contradicting the description above.  thc_ipts_feature()
then clamps to the new idev->max_rx and copies past the end of idev->feature
(thc_ipts_descriptor() has the same unrounded clamp).  Allocating desc and
feature with rx bytes avoids the slab out-of-bounds write.

[Severity: Medium]
Can thc_ipts_send() use a freed or NULL idev->tx_frame if a resume
reallocates the buffers?

Because idev->hid stays registered across suspend and resume, a
non-freezable HID worker such as hidinput_led_worker() can enter
thc_ipts_send() while thc_ipts_resume() reallocates buffers in
thc_ipts_buf_alloc():

CPU0 (hidinput_led_worker)        CPU1 (thc_ipts_resume)
thc_ipts_send()
  frame =3D idev->tx_frame;
                                  thc_ipts_start()
                                    thc_ipts_buf_alloc()
                                      thc_ipts_buf_free()
                                        kfree(idev->tx_frame)
                                      idev->tx_frame =3D kmalloc(...)
                                    WRITE_ONCE(idev->state, THC_IPTS_UP)
  mutex_lock(&idev->tx_lock)
  memcpy(frame + ..., data, len)  <-- use-after-free
  thc_dma_write(..., frame, ...)

thc_ipts_send() loads idev->tx_frame before taking idev->tx_lock and before
checking stopping or idev->state, and thc_ipts_buf_alloc() frees it without
holding idev->tx_lock.  Reading idev->tx_frame under idev->tx_lock after the
state checks, and holding idev->tx_lock across reallocation, closes the rac=
e.

[Severity: Medium]
Can writing THC_IPTS_UP after interrupts are enabled clobber a failed
recovery state?

In drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c:thc_ipts_start(),
thc_interrupt_enable(idev->thc, true) runs before thc_ipts_probe() finishes
thc_ipts_hid_add() and writes THC_IPTS_UP (and before thc_ipts_start()
writes THC_IPTS_UP on resume):

CPU0 (thc_ipts_probe)             CPU1 (thc_ipts_recover)
thc_ipts_start()
  thc_interrupt_enable(..., true)
thc_ipts_hid_add()
                                  thc_rxdma_reset() fails
                                  WRITE_ONCE(idev->state, THC_IPTS_CONFIG)
                                  /* leaves IRQ masked */
WRITE_ONCE(idev->state,
           THC_IPTS_UP)           <-- clobbers THC_IPTS_CONFIG

Once state is overwritten back to THC_IPTS_UP, subsequent thc_ipts_send()
calls pass the state check and stall for 1-second TxDMA timeouts on the
masked port, and a shared INTx interrupt can wake thc_ipts_thread() and
unmask the broken engine's interrupt.

> +A transfer error is recovered from a work item and not from the threaded
> +handler: resetting the receive engine takes the bus lock, which the write
> +path holds while it waits for the completion the handler delivers.  The
> +work item masks the port before it touches the engine.

[Severity: Medium]
Can a race on idev->tx_in_flight leave the port interrupt masked while
thc_ipts_send() waits inside thc_dma_write()?

thc_ipts_send() checks idev->recover_state before setting
idev->tx_in_flight, without a barrier pairing with thc_ipts_thread():

CPU0 (thc_ipts_send)              CPU1 (thc_ipts_thread)
mutex_lock(&idev->tx_lock)
test_bit(PENDING/STOPPING) -> 0
                                  /* IRQ masked at entry */
                                  thc_ipts_request_recover()
                                    set_bit(THC_IPTS_RECOVER_PENDING)
                                  READ_ONCE(idev->tx_in_flight) -> false
                                  /* skips thc_interrupt_enable() */
WRITE_ONCE(idev->tx_in_flight,
           true)
thc_dma_write(...)                <-- waits 1s for masked IRQ

Because write_complete_wait is only woken by thc_ipts_thread(), the write
stalls for the full 1-second timeout holding idev->tx_lock and blocks
recovery or teardown.  When triggered from thc_ipts_get_feature(), the
spurious -ETIMEDOUT sets idev->feature_state to THC_IPTS_FEATURE_OFF,
disabling feature reads until the port restarts.

Publishing idev->tx_in_flight before testing recover_state with paired
smp_mb() barriers on both sides prevents the missed unmask.

[Severity: Medium]
Does clearing THC_IPTS_RECOVER_PENDING and THC_IPTS_RECOVER_RUNNING in
thc_ipts_recover() before unmasking the interrupt race with thc_ipts_send()
and thc_ipts_stop()?

At the end of pci-ipts.c:thc_ipts_recover(), both recovery bits are cleared
while the interrupt is still masked, and thc_interrupt_enable() is skipped
if THC_IPTS_RECOVER_STOPPING becomes set:

CPU0 (thc_ipts_recover)   CPU1 (thc_ipts_send)     CPU2 (thc_ipts_stop)
clear_bit(PENDING)
clear_bit(RUNNING)
                          mutex_lock(&tx_lock)
                          thc_dma_write(...)
                                                   set_bit(STOPPING)
                                                   mutex_lock(&tx_lock)
if (!test_bit(STOPPING))
  /* skipped: IRQ stays masked */                  <-- 1s stall on tx_lock

Both thc_ipts_send() and thc_ipts_stop() then stall for the 1-second TxDMA
timeout (and thc_ipts_get_feature() would disable the feature channel).

Separately, on a shared INTx line, thc_ipts_thread() can run in that same
window, observe a new transfer error, set THC_IPTS_RECOVER_PENDING, and
leave the level-triggered interrupt masked; the finishing thc_ipts_recover()
then unmasks it without re-checking THC_IPTS_RECOVER_PENDING.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219112741.11-1=
-emfox@debian.org?part=3D6
