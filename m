Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750177;
	b=hiQDP0k0Ksl+zMSbOFiY+SQr8ZT2FSY4CUJwr23Q9PrHU0RfTjGfpeoF3QnItobETZAD
	 QEkeKAI4+SF3JTlgjNo8lwAUHgLxnNOQ7uuY+lXVDxBnx+Jr02D1Arpn39fFQAAqGeWhm
	 v4PHGPkTZMfL6KVWrKO4Oa3jN29Jxz8gPkV4JMFo8LTyCPObEnRCwVdgCBntGQ+jKKomp
	 Rgl00IHx3WMH/IZc0VszYeso+ykYaDQVYYc7TphZo2afdU4yBEHRffDbHF9lAsWnMmMNq
	 gkNLC2LdR912KIAG9m+APNVY8UFr5pQ4egKeTAMd7EaNsZCdiK8Iie7mVcEYLr5I6WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/UHjdDFsFdxszl1qlELaaXbRJantAnEGqxXmeivXbaM=;
	b=UWRI3hGcJq3R2furpryd2S2ZQIBNRChMk8+fEI4hCq0jKmFzNHNkzgPcznkxdgCnV/R5
	 5XMdMd+WZJCJi1L576daMMTPf/Wg8QjnYLnqxo4qBBXfbXwuXQ4bX6YBMml9vPc86hB1h
	 kL2EAwYR2+txLMCQtDPsq1RmX7mWTJYu1DLi2Jqdd/HD59kDs3v12SnOiW/5qSglzuopV
	 ICxuXrIaAolXqVvkczMIfBtB2WzGYY597fNf3pD6579yPDSK99sWBTr/FS8FOi0oN/qjZ
	 dqEjf3dhcP/6GnsDwNuJMR96Q2W5LQgQWHGwyRgFcIlgaO3d/Jyp4eyqKMQSfQENNww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgAZ3Ys+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C58F606A32D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 17:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgAZ3Ys+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B2731F00936;
	Tue,  8 Dec 2026 17:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750177;
	bh=/UHjdDFsFdxszl1qlELaaXbRJantAnEGqxXmeivXbaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mgAZ3Ys+715f+oXG3TYQAHAIkleA57X3VjsUD5bbPWVgJ+D/GQibU6TtWSASgz5yX
	 9Ik87zW6pKUIDR40ij87V+Ego8a5t6wlVzcX71AT0iyt5o8TYtA3+1H1FncMHJmYck
	 ILDJNXXSiwVsP2NI39nWCjgnKFa+DjFWmsPk91DHlxwIdcc0UHFuXAYbsXTwCv09Ah
	 X5LoZFLViiGV3CNX38bW7rNSTmQEQy0JfFQoE3pBFaSEq/132rIiw2WM6kasK6q/5V
	 X4X7nFGI9ZEWJMEQLsC8xqlYqctDtoSpm2z0CdkAoTT1Vg1TFy6KKgluGr00b5hK3Z
	 9sl7a1a2eY2qg==
Message-ID: <sashiko-outbox-257151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: steelseries: Fix Arctis 7 (2018) receiver lockup
 on status poll
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Zweber" <codemunkie@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208-arctis7-2018-status-fix-v1-1-a77dfd857387@gmail.com>
References: <20261208-arctis7-2018-status-fix-v1-1-a77dfd857387@gmail.com>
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
Date: Tue, 08 Dec 2026 17:16:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: steelseries: unlocked reinit_completion() races with
  complete()
- [Low] HID: steelseries: remove() stalls up to 500ms without waking
  status_reply
--

commit 436c8bb0eb9011a81ae6b7e6240308d91eb7823d
Author: Ben Zweber <codemunkie@gmail.com>

HID: steelseries: Fix Arctis 7 (2018) receiver lockup on status poll

This commit changes steelseries_arctis_7_2018_request_status() to wait for
the connection status reply on a completion before sending the battery
request, and skips the battery request when the headset is not connected.

> diff --git a/drivers/hid/hid-steelseries-arctis.c b/drivers/hid/hid-steel=
series-arctis.c
> index aa512342782ec..dfd00339e9749 100644
> --- a/drivers/hid/hid-steelseries-arctis.c
> +++ b/drivers/hid/hid-steelseries-arctis.c

[ ... ]

> @@ -102,16 +104,38 @@ static int steelseries_arctis_1_request_status(stru=
ct hid_device *hdev)
>  	return steelseries_send_output_report(hdev, data, sizeof(data));
>  }
> =20
> +#define STEELSERIES_ARCTIS_7_2018_REPLY_TIMEOUT_MS	500
> +
> +/*
> + * A battery request while the headset is unlinked breaks the receiver u=
ntil
> + * it is replugged, and overlapping requests get mixed-up replies.
> + */
>  static int steelseries_arctis_7_2018_request_status(struct hid_device *h=
dev)
>  {
> +	struct steelseries_device *sd =3D hid_get_drvdata(hdev);
>  	const u8 connection[] =3D { 0x06, 0x14 };
>  	const u8 battery[] =3D { 0x06, 0x18 };
> +	unsigned long flags;
> +	bool connected;
>  	int ret;
> =20
> +	reinit_completion(&sd->status_reply);
>  	ret =3D steelseries_send_output_report(hdev, connection, sizeof(connect=
ion));
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can reinit_completion(&sd->status_reply) race with
complete(&sd->status_reply) in steelseries_arctis_7_2018_parse_status()?

reinit_completion() writes status_reply.done =3D 0 without taking any lock,
while steelseries_arctis_raw_event() calls parse_status() and complete()
under sd->lock on any incoming 0x06 0x14 report (for example a late reply
from a timed-out poll):

CPU0 (status_work)                CPU1 (raw_event)
steelseries_arctis_7_2018_request_status()
                                  steelseries_arctis_raw_event()
                                    spin_lock_irqsave(&sd->lock)
                                    ...
                                      complete(&sd->status_reply)
                                        reads status_reply.done
  reinit_completion(&sd->status_reply)
    status_reply.done =3D 0  <-- data race
                                        writes status_reply.done =3D old + 1
                                    spin_unlock_irqrestore(&sd->lock)
  steelseries_send_output_report(...)
  wait_for_completion_timeout(...)  <-- returns immediately

When the reset is lost, wait_for_completion_timeout() returns without
waiting for the new connection reply, reads a stale sd->headset_connected,
and can send the battery request back to back with the in-flight
connection request or while the headset is unlinked.

Holding sd->lock around reinit_completion() (and gating complete() on an
awaiting-reply flag under sd->lock, as steelseries_rival3_battery_work()
does in drivers/hid/hid-steelseries.c) would prevent this race.

> =20
> +	if (!wait_for_completion_timeout(&sd->status_reply,
> +			msecs_to_jiffies(STEELSERIES_ARCTIS_7_2018_REPLY_TIMEOUT_MS))) {
> +		hid_dbg(hdev, "No reply to connection status request\n");
> +		return -ETIMEDOUT;
> +	}
> +
> +	spin_lock_irqsave(&sd->lock, flags);
> +	connected =3D sd->headset_connected;
> +	spin_unlock_irqrestore(&sd->lock, flags);
> +	if (!connected)
> +		return 0;
> +
>  	return steelseries_send_output_report(hdev, battery, sizeof(battery));
>  }

[Severity: Low]
Can wait_for_completion_timeout() stall steelseries_arctis_remove() for up
to 500 ms on device disconnect or unbind?

hid_device_remove() holds hdev->driver_input_lock across
steelseries_arctis_remove(), so __hid_input_report() drops incoming
reports, and sd->removed =3D true prevents raw_event() from running.

Because steelseries_arctis_remove() calls cancel_delayed_work_sync()
without waking sd->status_reply, a waiting status_work stalls teardown for
up to 500 ms while holding USB and HID locks.

Because sd->removed is never checked in this function, it can also send
the connection or battery output report after teardown has started.

Calling complete_all(&sd->status_reply) under sd->lock after setting
sd->removed =3D true in steelseries_arctis_remove(), and checking
sd->removed under sd->lock around the wait, would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-arctis7-20=
18-status-fix-v1-1-a77dfd857387@gmail.com?part=3D1
