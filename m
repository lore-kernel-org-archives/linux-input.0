Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653632;
	b=S/fcPhi4V9Hfsl1Xyz01PT3ajRnkv2rgXpeRe+VjIWXzYLC5TxhTNQy/h974pWOJ91d7
	 9pRizs9tcRSdpHNui0iCNVa/ogWeX2bOuz/vwProwmypjUWstFY+d2MmA8PZwo5hqehoy
	 yAQDuf0AwPHgnzb/lVMRQTnwF7cQjumMUEi+t+DTty+fQPPIKbkV2+XzAb5iKR8g+I8W9
	 pu25w6rSqYFz2tTDFkPbX0Winxed318a+BfuwSsjHl3t/hztWlrquvcKxjo4UYn9e10yc
	 zr3hSMBwFFzr5sN5dVHoRlnr10S+zAs0l2vH59dii9p77UTLoTUJILtdPEuFbRVAO9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rVxSrCectxMbJ00cszQOQgielp9LKihpCG7Jc3B7a78=;
	b=iuzxiP7VUU0ySPHV6n/kG2fFYatWGdgbL3nTRs7ZR+hYUDOrQhyxiw3D57ciGfJ7/3zh
	 bjoOh3ZZz6cxn/tjLcfh9p1o6HxMDWxScJzO1UI8o4SbLOLOT8qDUDPWLJDib4pQjo469
	 K3jYf1Y/wLmk0DtwLyeojtmQcLqY7TyP6F4v8Ubj+sY424Pu48jPyKuQqPAqBaBBeFK0t
	 edxnopHfomyln2DWC+UBkw7F1fVLfpzbTOCGaUG+628z+r0HVZcUq0+qtNxuMzJvkPoSN
	 1tFiXTeUoKOhIqWDlJaF3HnC06ZKEo1JhQq01N5Oyn9l/uyjfldILBDYWCUX/1U5UAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENaDaSF5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF58E606A31D;
	Mon,  7 Dec 2026 14:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENaDaSF5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502CF1F00936;
	Mon,  7 Dec 2026 14:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653632;
	bh=rVxSrCectxMbJ00cszQOQgielp9LKihpCG7Jc3B7a78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ENaDaSF5uZgRg3CKoqW41yqG2QprTpF2ljDABWuZoyb5HU1ak+8hyYeNNHHPIKZUB
	 g2av5kJCZZ1IbE57yav2DmT7p+dIS1cW7pT0zYSrrODh6lR+L1GiNYbiWpon4qf9H9
	 /d+FRD7e3TZPSVe/H13WplwchYEgmx9FfiG+vG+mw6y97pbwb1ZKrQdo/qsF7pqtAM
	 VqHNZV3qJaPL2mWlS/qxTIZ1NTBcBteeBfLUPGGTvRwt12QCIIDBDd0nVFCu5A+/Cp
	 OiCwBAyb83bY7WsjIzxylghpSTJDJ1YFixHQ8rkv/sr9N5m3WrSqID6jH+VkYOSuYz
	 0Vlgep857XH3w==
Message-ID: <sashiko-outbox-254238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/8] HID: apple: Add DockChannel HID transport driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Reeves" <michael.reeves077@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-6-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-6-5981a5a9700d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:27:11 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] HID: dockchannel: stack and heap UAF in dchid_send() on mailbox
  timeout
- [Medium] HID: dockchannel: unsynchronized access to device_id and
  serial
- [Medium] HID: dockchannel: unconditional ASC halt on RTKit init
  failure
- [Medium] HID: dockchannel: RX IRQ enabled before dchid->dc_mbox is
  assigned
- [Medium] HID: dockchannel: tx_seq not incremented on dchid_send() TX
  timeout
- [Medium] HID: apple: unsynchronized access to iface->hid and
  iface->open
- [Medium] HID: apple: costly high-order devm_kmalloc() for CPU-only
  rx_buf
- [Medium] HID: apple: high-order GFP_ATOMIC kzalloc() in
  dchid_process_packet()
- [Medium] HID: apple: dchid_shutdown() drops EVENT_READY without waking
  ready waiters
- [Low] HID: dockchannel: commit message misstates HID interface
  discovery
- [Low] HID: dockchannel: orphaned devm allocations on
  dchid_get_interface() error
- [Low] HID: apple: missing HID_MAX_DESCRIPTOR_SIZE check in
  dchid_handle_descriptor()
- [Low] HID: apple: data race on creating/deferred flags in
  dchid_create_interface()
- [Low] HID: apple: unsynchronized hid_desc publication in
  dchid_handle_descriptor()
--

commit d85e41b40f16e8620a46d1f35ad6b26eacf49a72
Author: Michael Reeves <michael.reeves077@gmail.com>

HID: apple: Add DockChannel HID transport driver

This commit adds the Apple DockChannel HID transport driver, which boots
the MTP coprocessor via RTKit and exposes its HID interfaces over the
DockChannel mailbox.

> Boot MTP through RTKit and register the HID interfaces described in
> devicetree.

[Severity: Low]
Is this description accurate?  Devicetree only provides the transport node
properties, while dchid_handle_init() discovers HID interfaces dynamically
from firmware EVENT_INIT packets and filters them in dchid_get_interface()
against a hardcoded allowlist ("comm", "stm", "keyboard").

> diff --git a/drivers/hid/dockchannel/apple-hid.c b/drivers/hid/dockchanne=
l/apple-hid.c
> new file mode 100644
> index 0000000000000..03bbbaf482a29
> --- /dev/null
> +++ b/drivers/hid/dockchannel/apple-hid.c
> @@ -0,0 +1,1200 @@

[ ... ]

> +	iface =3D devm_kzalloc(dchid->dev, sizeof(*iface), GFP_KERNEL);
> +	if (!iface)
> +		goto err_unlock;
> +
> +	iface->index =3D index;
> +	iface->name =3D devm_kstrdup(dchid->dev, name, GFP_KERNEL);
> +	if (!iface->name)
> +		goto err_unlock;

[ ... ]

> +err_unlock:
> +	mutex_unlock(&dchid->ifaces_lock);
> +	return NULL;

[Severity: Low]
Does this error path leak iface and iface->name until driver unbind?
Because dchid_get_interface() runs at runtime during EVENT_INIT handling,
a later failure in devm_kstrdup(), alloc_ordered_workqueue(), or
devm_add_action_or_reset() leaves those devm allocations attached to
dchid->dev without publishing iface in dchid->ifaces[index].  Calling
devm_kfree() on iface->name and iface on error avoids orphaned allocations
if firmware retries EVENT_INIT under memory pressure.

[ ... ]

> +static int dchid_send(struct dchid_iface *iface, u32 flags, const void *=
msg,
> +		      size_t size)
> +{
> +	struct dchid_dev *dchid =3D iface->dchid;
> +	struct apple_dockchannel_msg dc_msg;

[ ... ]

> +	dc_msg.data =3D buf;
> +	dc_msg.len =3D total_len;
> +	ret =3D mbox_send_message(dchid->dc_mbox, &dc_msg);
> +	kfree(buf);
> +
> +	return ret < 0 ? ret : 0;
> +}

[Severity: High]
Can this cause a stack use-after-return on dc_msg and a heap use-after-free
on buf when mbox_send_message() times out?

apple_dockchannel_send_data() returns -EBUSY when dc->tx_active is still
set or the TX FIFO is non-empty.  In mailbox core, msg_submit() leaves
&dc_msg queued in chan->msg_data[] when send_data() returns -EBUSY, and
on timeout tx_tick(chan, -ETIME) still leaves it queued if the retry gets
-EBUSY again.  dchid_send() then frees buf and returns, popping dc_msg off
the stack.

CPU0 (dchid_cmd)                  CPU1 (dockchannel irq thread)
dchid_send()
  mbox_send_message(&dc_msg)
    add_to_rbuf(&dc_msg)
    msg_submit() -> -EBUSY
    timeout -> tx_tick(-ETIME)
      msg_submit() -> -EBUSY
  kfree(buf)
  return -ETIME (dc_msg popped)
                                  apple_dockchannel_irq_thread()
                                    mbox_chan_txdone() -> msg_submit()
                                      apple_dockchannel_send_data(&dc_msg)
                                        <-- use-after-free on dc_msg & buf

When the TX FIFO later drains, the mailbox IRQ thread dereferences the
dangling &dc_msg pointer and reads freed heap or stack memory into the
hardware TX FIFO.

[ ... ]

> +	ret =3D dchid_send(iface, out_flags, data, size);
> +	if (ret < 0) {
> +		spin_lock_irqsave(&iface->out_lock, flags);
> +		iface->out_report =3D -1;
> +		iface->resp_buf =3D NULL;
> +		iface->resp_size =3D 0;
> +		spin_unlock_irqrestore(&iface->out_lock, flags);
> +		goto out_unlock;
> +	}

[Severity: Medium]
Should iface->tx_seq be incremented on this error path when dchid_send()
returns -ETIME?

apple_dockchannel_send_data() writes the packet into the hardware TX FIFO
before mbox_send_message() waits for the TX-empty interrupt.  If that wait
times out, the packet with hdr->seq =3D=3D iface->tx_seq is already in the
FIFO and may still be processed by firmware.  Jumping to out_unlock skips
iface->tx_seq++, so a delayed reply for the timed-out command can match a
subsequent retry on the same interface in dchid_handle_ack() and complete
it with stale status or response data.

[ ... ]

> +done:
> +	iface->creating =3D false;
> +}
> +
> +static int dchid_create_interface(struct dchid_iface *iface)
> +{
> +	if (iface->creating)
> +		return -EBUSY;
> +
> +	iface->creating =3D true;
> +	return queue_work(iface->dchid->new_iface_wq, &iface->create_work);
> +}

[Severity: Low]
Are iface->creating and iface->deferred accessed without synchronization
between dchid->comm->wq and dchid->new_iface_wq?

dchid_create_interface() reads and sets iface->creating on comm->wq while
dchid_create_interface_work() clears it with a plain store on
new_iface_wq.  Similarly, dchid_handle_ready() reads iface->deferred on
comm->wq while dchid_create_interface_work() clears it on new_iface_wq.
If firmware sends a duplicate EVENT_INIT or STM EVENT_READY while
create_work is in flight, both flags are subject to KCSAN data races.

[ ... ]

> +static void dchid_handle_descriptor(struct dchid_iface *iface, void *hid=
_desc,
> +				    size_t desc_len)
> +{
> +	u8 *rdesc;
> +	int i;
> +
> +	/* Keep the descriptor stable while creation and HID parsing run. */
> +	if (!desc_len || iface->hid_desc)
> +		return;
> +
> +	rdesc =3D devm_kmemdup(iface->dchid->dev, hid_desc, desc_len,
> +			     GFP_KERNEL);

[Severity: Low]
Should dchid_handle_descriptor() reject desc_len > HID_MAX_DESCRIPTOR_SIZE?

hid_parse_report() relies on transport drivers to enforce the 4096-byte
limit.  If firmware sends a larger INIT_HID_DESCRIPTOR block,
call_hid_bpf_rdesc_fixup() copies at most HID_MAX_DESCRIPTOR_SIZE bytes
and then krealloc()s to *size, exposing uninitialized heap memory beyond
4096 bytes.

[ ... ]

> +	iface->hid_desc =3D rdesc;
> +	iface->hid_desc_len =3D desc_len;
> +}

[Severity: Low]
Can dchid_handle_descriptor() race with dchid_create_interface_work() and
dchid_parse() when publishing iface->hid_desc and iface->hid_desc_len?

dchid_handle_init() queues create_work even when iface->hid_desc is still
NULL.  If a second EVENT_INIT arrives on comm->wq with an
INIT_HID_DESCRIPTOR block while create_work runs on new_iface_wq, these
plain stores write hid_desc before hid_desc_len without a lock or release
barrier, so new_iface_wq can see a non-NULL hid_desc with hid_desc_len =3D=
=3D 0
or lack acquire ordering for the descriptor fixups in dchid_parse().
Skipping create_work until iface->hid_desc is set, or writing hid_desc_len
before publishing hid_desc with smp_store_release() / smp_load_acquire(),
would avoid the race.

[ ... ]

> +	/* When STM is ready, grab global device info */
> +	if (!strcmp(iface->name, "stm")) {
> +		ret =3D dchid_get_report_cmd(iface, STM_REPORT_ID, &dchid->device_id,
> +					   sizeof(dchid->device_id));
> +		if (ret < (int)sizeof(dchid->device_id)) {
> +			dev_warn(iface->dchid->dev, "failed to get device ID from STM\n");
> +			/* Fake it and keep going. Things might still work. */
> +			memset(&dchid->device_id, 0, sizeof(dchid->device_id));
> +		}
> +
> +		ret =3D dchid_get_report_cmd(iface, STM_REPORT_SERIAL, dchid->serial,
> +					   sizeof(dchid->serial) - 1);
> +		if (ret < 0) {
> +			dev_warn(iface->dchid->dev, "failed to get serial from STM\n");
> +			dchid->serial[0] =3D 0;
> +		} else {
> +			dchid->serial[ret] =3D 0;
> +		}

[Severity: Medium]
Can dchid_handle_ready() race with dchid_create_interface_work() on
dchid->device_id and dchid->serial?

dchid_handle_ready() runs on comm->wq and passes &dchid->device_id and
dchid->serial directly as response buffers (written via memcpy() in
dchid_handle_ack() and zeroed here on error) with no lock and no one-shot
guard.  Concurrently, dchid_create_interface_work() reads both fields on
new_iface_wq without synchronization.

comm->wq / mbox irq thread        new_iface_wq
dchid_handle_ready("stm")
  dchid_get_report_cmd(&device_id)
    dchid_handle_ack()
      memcpy(&dchid->device_id)   dchid_create_interface_work()
                                    strscpy(hid->uniq, dchid->serial)
                                    hid->vendor =3D dchid->device_id...
                                      <-- data race / torn IDs or serial

A repeated STM EVENT_READY while interface creation is running (or an STM
EVENT_READY when apple,has-stm is absent) can copy torn or zeroed device
IDs or a corrupted serial string into the registered hid_device.

[ ... ]

> +static void dchid_handle_report(struct dchid_iface *iface, void *data, s=
ize_t length)
> +{
> +	if (!iface->hid || !iface->open)
> +		return;
> +
> +	hid_safe_input_report(iface->hid, HID_INPUT_REPORT, data, length, lengt=
h, 1);
> +}

[Severity: Medium]
Can dchid_handle_report() race with dchid_create_interface_work(),
dchid_open(), and dchid_close() on iface->hid and iface->open?

iface->hid is written with plain stores on new_iface_wq (and cleared on
hid_add_device() failure), and iface->open is written with plain stores in
dchid_open() and dchid_close() under hdev->ll_open_lock.  Because
dchid_handle_report() runs on iface->wq without holding a shared lock or
using READ_ONCE() / smp_load_acquire(), the compiler can reload iface->hid
between the NULL check and hid_safe_input_report(), and on ARM64 the
published hid_device state lacks release/acquire ordering.

[ ... ]

> +	work =3D kzalloc(sizeof(*work) + payload_len, GFP_ATOMIC);
> +	if (!work)
> +		return;
> +
> +	work->hdr =3D *hdr;
> +	work->iface =3D iface;
> +	memcpy(work->data, payload, payload_len);
> +	INIT_WORK(&work->work, dchid_packet_work);

[Severity: Medium]
Can this GFP_ATOMIC kzalloc() fail under memory fragmentation and silently
drop large reassembled packets?

dchid_consume_rx() reassembles packets up to DCHID_MAX_PAYLOAD (65535
bytes), so this requests up to an order-5 (128 KiB) physically contiguous
atomic allocation on 4K-page arm64 kernels, with no vmalloc fallback and
redundant zeroing before every field is overwritten.  Because the
DockChannel RX callback runs in threaded IRQ context, using
kvmalloc(struct_size(work, data, payload_len), GFP_ATOMIC) with kvfree()
avoids high-order contiguity failures, and rate-limited error logging
avoids silent drops.

[ ... ]

> +	/* Stop queueing reports, but keep receiving command acknowledgements. =
*/
> +	spin_lock_irqsave(&dchid->rx_lock, flags);
> +	WRITE_ONCE(dchid->stopping, true);
> +	spin_unlock_irqrestore(&dchid->rx_lock, flags);
> +
> +	/* Comm work can create interfaces, so drain it before walking ifaces. =
*/
> +	flush_workqueue(dchid->comm->wq);
> +
> +	/* Packet work can queue creation work; drain the queues in that order.=
 */
> +	for (i =3D 0; i < MAX_INTERFACES; i++) {
> +		struct dchid_iface *iface =3D dchid->ifaces[i];
> +
> +		if (iface)
> +			flush_workqueue(iface->wq);
> +	}
> +	flush_workqueue(dchid->new_iface_wq);
> +
> +	/*
> +	 * HID disconnect waits for outstanding userspace requests and LED work.
> +	 * Keep the mailbox alive until those command callers have finished.
> +	 */
> +	for (i =3D 0; i < MAX_INTERFACES; i++) {
> +		struct dchid_iface *iface =3D dchid->ifaces[i];
> +
> +		if (iface && iface->hid)
> +			hid_destroy_device(iface->hid);
> +	}

[Severity: Medium]
Does dchid_shutdown() stall for START_TIMEOUT_MS (2000 ms) per interface
when teardown races with interface startup or first open?

Once dchid->stopping is set, dchid_process_packet() drops incoming
DCHID_CHANNEL_REPORT packets, which includes EVENT_READY on IFACE_COMM.
Because dchid_shutdown() never calls complete_all(&iface->ready), any
waiter in dchid_create_interface_work() or dchid_open() blocks until the
2-second timeout expires and logs a spurious timeout error.  If a
concurrent hidraw_open() is inside dchid_open(), it also holds the global
minors_rwsem write lock for the full timeout while hid_destroy_device()
waits in hidraw_disconnect().

Waking ready waiters with complete_all(&iface->ready) after setting
dchid->stopping, and checking READ_ONCE(iface->dchid->stopping) in
dchid_open(), would let teardown finish without waiting for timeouts.

[ ... ]

> +	dchid->rx_buf =3D devm_kmalloc(dev, DCHID_RX_BUF_SIZE, GFP_KERNEL);
> +	if (!dchid->rx_buf)
> +		return -ENOMEM;

[Severity: Medium]
Does rx_buf need physically contiguous memory from devm_kmalloc()?

DCHID_RX_BUF_SIZE is 65547 bytes, which pushes devm_kmalloc() into an
order-5 (128 KiB) page allocation on 4K-page arm64 kernels (exceeding
PAGE_ALLOC_COSTLY_ORDER).  Because DockChannel transfers use PIO and
rx_buf is only accessed by the CPU, kvmalloc() paired with a devm kvfree
action avoids compaction stalls or -ENOMEM probe failures under memory
fragmentation.

[ ... ]

> +	dchid->dc_mbox =3D mbox_request_channel_byname(&dchid->dc_mbox_client,
> +						     "dockchannel");
> +	if (IS_ERR(dchid->dc_mbox))
> +		return dev_err_probe(dev, PTR_ERR(dchid->dc_mbox),
> +				     "failed to request DockChannel mailbox\n");

[Severity: Medium]
Can dchid_rx_callback() trigger a dchid_send() before dchid->dc_mbox is
assigned?

mbox_request_channel_byname() calls apple_dockchannel_startup()
synchronously, which enables the RX interrupt before returning the channel
pointer.  Because dchid->comm is already published in dchid->ifaces[],
leftover bytes in the RX FIFO can queue work that reaches
mbox_send_message(dchid->dc_mbox, ...) while dchid->dc_mbox is still NULL,
failing with -EINVAL and aborting interface enablement or STM ID reads.

> +	dchid->rtk =3D devm_apple_rtkit_init(dev, dchid, "asc", 0, &dchid_rtkit=
_ops);
> +	if (IS_ERR(dchid->rtk)) {
> +		ret =3D dev_err_probe(dev, PTR_ERR(dchid->rtk), "failed to init RTKit\=
n");
> +		goto err_shutdown;
> +	}
> +
> +	writel_relaxed(APPLE_ASC_CPU_CONTROL_RUN,
> +		       dchid->asc_base + APPLE_ASC_CPU_CONTROL);

[Severity: Medium]
Does jumping to err_shutdown here unconditionally halt the ASC coprocessor
even though probe never started it?

If devm_apple_rtkit_init() fails (for example with -EPROBE_DEFER when
mtp_mbox has not probed yet), dchid_shutdown() skips apple_rtkit_quiesce()
but still writes 0 to APPLE_ASC_CPU_CONTROL, abruptly halting any
bootloader or firmware state before APPLE_ASC_CPU_CONTROL_RUN was ever
written.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-apple-m=
tp-keyboard-v6-0-5981a5a9700d@gmail.com?part=3D6
