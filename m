Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077918;
	b=ZYVB18x+B4sfWUc6Xe6FaF1vGX1SROy1otdTgRYgqxxWgSL6NnSEXcwOLQdaox/jZEOm
	 f2Z2tAJr3nnsy593Q3AtHaVIqyMTR506qxxcQkY9w+afn2vR8a3dTnAUrzINvYKPe2pxP
	 w8JTOoDxhhyENSKLOX1I+ePNqtFh5tuncCxrNJBUXYQFh5R9A2MMvRQxU8uq6oInULRyt
	 PH6TnACym+CorAzN39hVV2jTqnZF6sb7NMcB7e0b5zaXP8wmkmZ1dWu9jYMBsL3cUnnWq
	 fHpQWwxgLLjGGEDkNvkzOg8fwL+ruBl4l4qrMBjOcjNYMEmMmxMb/xmfs8frK7xAmFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Yr15nCdxRYLp5VByaXK4o9HmHmqr+lwmCmnZvcoG/s=;
	b=2eUYj12nU7Pa7g1Db71GRUI22gx1WBWcXdN996NMIGPoWUUElEv2q66lqeNaqUMO7Ogi
	 3Hms341gtyTP6mEko/6RtH3rzN64PdU9hemBPJgBEMoV+FWDFlvPERxbaaQoiLyMiskjO
	 To0GAJibo2e+93wdwcLd1Jfx8UcAg0jeZ6bafxXreipA72py+6GYwh2yoq/eSPDXSTCuA
	 WAzjfBtCWw81LOy2RVAtwYXvc+v3ngcKe1a2gh65+LiNaYKGJOl7PQuBxun3rcB0pal7L
	 KIuU5zWZdKYG64CQWqDs2AdhPaeQEccrpwsPes8UZ29hHyFqS7loaHsP72tqj8wo/lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF8CQlBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89D3606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 12:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF8CQlBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57AA61F00936;
	Sat, 12 Dec 2026 12:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797077917;
	bh=3Yr15nCdxRYLp5VByaXK4o9HmHmqr+lwmCmnZvcoG/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EF8CQlBwXVORcu68ohZb3j8HK1HfGZtxdZdLIx+r9w00TCSlS03FouT3M+odfOMX8
	 bAff0s9rfkGNUvdmdlScwT5XgxSYR3gJ3W/fmsYjg/A7sSURUcoKDq8DcrWd0ZFoPL
	 5pPxsWS4IJAIROpsLw+KQWXnjG5UsEO/dmuCjvw5lHpWJObj4xhjfXWsXfqceGbhoh
	 cus7gCyyRPx8Wdyef/h6cbdgsSBFuLymH6N8ObYTrRBPia2F7D04kbQndACmh90KIR
	 QvcwMaD/IRcQ78mykbylN4KRblFLddPLYrvkcXsnEtc6GKB2HmiQPw0n4ZZvsWiylk
	 j7cr1FhrpXaLw==
Message-ID: <sashiko-outbox-265525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] HID: hyperx: add HyperX Cloud Stinger Core Wireless
 + 7.1 mute and link status
Reply-To: sashiko-reviews@lists.linux.dev
To: Veltos-Core <veltoscore@proton.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212-hid-hyperx-stinger-v1-2-f8a97dee9508@proton.me>
References: <20261212-hid-hyperx-stinger-v1-0-f8a97dee9508@proton.me>
 <20261212-hid-hyperx-stinger-v1-2-f8a97dee9508@proton.me>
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
Date: Sat, 12 Dec 2026 12:18:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: hyperx: uncancelled mute_work races with new mute in
  hyperx_stinger
- [Medium] HID: hyperx: hyperx_probe() mutates wireless_status before
  hid_hw_open()
--

commit 4cdd033b2e591ffb5b831982e1882bc8034aa358
Author: Veltos-Core <veltoscore@proton.me>

HID: hyperx: add HyperX Cloud Stinger Core Wireless + 7.1 mute and link sta=
tus

This commit adds support for the Kingston HyperX Cloud Stinger Core Wireles=
s +
7.1 dongle to hid-hyperx, handling deferred flip-to-mute reports, suppressi=
ng
a power-on Consumer Control glitch, and reporting wireless link status.

> diff --git a/drivers/hid/hid-hyperx.c b/drivers/hid/hid-hyperx.c
> index f16d542df6bbc..2bf520f4b19ba 100644
> --- a/drivers/hid/hid-hyperx.c
> +++ b/drivers/hid/hid-hyperx.c

[ ... ]

> +static void hyperx_stinger_mute_work(struct work_struct *work)
> +{
> +	struct hyperx_drvdata *drvdata =3D
> +		container_of(work, struct hyperx_drvdata, mute_work.work);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&drvdata->lock, flags);
> +	if (drvdata->mute_pending && !drvdata->removed) {
> +		drvdata->mute_pending =3D false;
> +		hyperx_emit_micmute(drvdata, true);
> +	}
> +	spin_unlock_irqrestore(&drvdata->lock, flags);
> +}

[ ... ]

> +	if (data[0] =3D=3D HYPERX_STINGER_REPORT_MUTE) {
> +		bool muted =3D !!(data[1] & HYPERX_STINGER_MUTE_BIT);
> +
> +		/*
> +		 * Firmware emits a spurious muted report ~430 ms before
> +		 * POWER_OFF (0x64 0x03) without sending an unmuted report on
> +		 * the next POWER_ON. Defer muted transitions so a pending
> +		 * shutdown mute is cancelled when POWER_OFF arrives.
> +		 */
> +		spin_lock_irqsave(&drvdata->lock, flags);
> +		if (muted) {
> +			if (!drvdata->removed &&
> +			    (!drvdata->have_mute_state || !drvdata->muted)) {
> +				drvdata->mute_pending =3D true;
> +				mod_delayed_work(system_percpu_wq,
> +						 &drvdata->mute_work,
> +						 mute_delay);
> +			}
> +		} else if (drvdata->mute_pending) {
> +			drvdata->mute_pending =3D false;
> +			drvdata->muted =3D false;
> +			drvdata->have_mute_state =3D true;
> +		} else {
> +			hyperx_emit_micmute(drvdata, false);
> +		}
> +		spin_unlock_irqrestore(&drvdata->lock, flags);
> +		return 0;
> +	}
> +
> +	if (data[0] =3D=3D HYPERX_STINGER_REPORT_POWER) {
> +		if (data[1] =3D=3D HYPERX_STINGER_POWER_ON)
> +			new_connected =3D true;
> +		else if (data[1] =3D=3D HYPERX_STINGER_POWER_OFF)
> +			new_connected =3D false;
> +		else
> +			return 0;
> +
> +		spin_lock_irqsave(&drvdata->lock, flags);
> +		if (!new_connected)
> +			drvdata->mute_pending =3D false;

[Severity: Medium]
Can an uncancelled drvdata->mute_work race with a newly armed mute and emit
KEY_MICMUTE immediately without waiting for the 700 ms deferral?

Clearing drvdata->mute_pending on unmute or power-off does not cancel
drvdata->mute_work.  When that stale timer expires, process_one_work() clea=
rs
WORK_STRUCT_PENDING_BIT before calling hyperx_stinger_mute_work(), so a
concurrent mod_delayed_work() cannot stop the already-running worker:

CPU0 (raw_event)                  CPU1 (kworker)
--------------------------------  --------------------------------
muted -> mute_pending =3D true
         mod_delayed_work(+700ms)
unmute / power-off
  mute_pending =3D false
  (mute_work stays armed)
                                  timer fires -> process_one_work()
                                    clear WORK_STRUCT_PENDING_BIT
                                    hyperx_stinger_mute_work()
spin_lock(&drvdata->lock)
new muted -> mute_pending =3D true
  mod_delayed_work(+700ms)
spin_unlock(&drvdata->lock)
                                      spin_lock(&drvdata->lock)
                                      sees mute_pending =3D=3D true
                                      hyperx_emit_micmute(true)
                                        <-- emits with 0 ms delay

Because hyperx_stinger_mute_work() only checks drvdata->mute_pending, the
stale worker immediately consumes the new mute, defeating the shutdown-mute
suppression and leaving userspace mute state inverted on the next power-on.
Leaving drvdata->mute_work armed also causes a needless timer wakeup after
every headset power-off and quick unmute.

Cancelling drvdata->mute_work on unmute and power-off, together with checki=
ng
a deadline or generation counter in hyperx_stinger_mute_work(), would avoid
both issues.

[ ... ]

> +	if (drvdata->type =3D=3D HYPERX_STINGER_CORE_WL) {
> +		hyperx_set_wireless_status(hdev, false);
> +
> +		ret =3D hid_hw_open(hdev);
> +		if (ret) {
> +			hyperx_stinger_teardown(drvdata);
> +			hid_hw_stop(hdev);
> +			return ret;
> +		}
> +	}

[Severity: Medium]
If hid_hw_open() fails in hyperx_probe(), does this leave the parent USB
interface stuck with wireless_status set to disconnected?

hyperx_set_wireless_status() changes intf->wireless_status from
USB_WIRELESS_STATUS_NA to USB_WIRELESS_STATUS_DISCONNECTED, which permanent=
ly
exposes the wireless_status sysfs attribute on the parent usb_interface.
Because usbhid stays bound on HID probe failure and the error path does not
restore it, the interface remains stuck reporting disconnected until a
physical USB disconnect or reset.

Since hid_device_probe() holds hdev->driver_input_lock throughout
hyperx_probe(), hyperx_raw_event() cannot run until probe returns, so calli=
ng
hyperx_set_wireless_status() after hid_hw_open() succeeds avoids leaking th=
at
state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-hid-hyperx=
-stinger-v1-0-f8a97dee9508@proton.me?part=3D2
