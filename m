Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832483;
	b=lBCE9+BtZ3kNMb1bEwHrgR+/UccLhaI/AarrmdCSOZZOEZ4VimjhUBTPg5dncxHaHona
	 u3eBA4GQv7NNqbxCSGKnKHEpQkNbavUJ6GC7a0LML1XtfYZEs+MDJH11lOeRtl+1STHQE
	 aRcpyUFBEJykES6XI5iy3owIcmLEIptEiF4G8vpm4ijwU6cJowx4izc7XUb6rCNPG/mD/
	 s71gKwv4bZkrLJppRczA0UtQEi10/1Kc47qOfxp57J06H7QoJMNML3WBJx/1o74G0ZqMG
	 AF9qUFUi8jG8jIxQmmwxsnw0glhOyA+iC5fEEvcw0G8CGNJqYep54NX5u/NAo/VnTlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=77SPhFx78spOuuEYzeRAYIMAxMKC81dQtFDny42+h6E=;
	b=EYp3CKz85F4njR6qc9/0aE/L8Mdg3KqymELieQyvgVv6ZD3h5GJLeD1qjKXHAhrMS4ZZ
	 XVSevrbJcuWDVoQJ0kuCM8ZRq7P2l8mUbmFIG5hwFnagtDaKCBbDbHNfFaqJM6mXKsO2q
	 zxuexOeyS9z2NnXXjF7mC0PhTTt3frLu3Ijw2qv8KSVBb6qDW/AjB7ck3asehiTGhVSS5
	 STJqrzlp35w38V0WYWya75PJMtqg3zH40Gkq03KNrMgc6Rjgb5Co/A5lmOFbB6r45hOQa
	 Ni8nxCZwHc/mmbDv60FOr7SpxwsLL8g9MQMyWhWtm/wF61WWXsPVfRTBO16rLmE6fRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l1/EcuaQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14474606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 16:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1/EcuaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80891F00A07;
	Wed,  9 Dec 2026 16:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832482;
	bh=77SPhFx78spOuuEYzeRAYIMAxMKC81dQtFDny42+h6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l1/EcuaQEPg/PDpp7LBcKapK9UCdCZEUiRLcSjAz6LGXWB/1t67wY7IcSXh9OAeCb
	 o0h85dF8Xg6jI2rmnzs79lU3/9PdQjGebxeT96A3HwCbrWr43iMnn783zm7hyvD67T
	 kqSN2NpltkIiQzELmAW9avLG0qMD5+cd62ctpz9OZhrI2BPt//aloZYqfFKXGQ/jLq
	 7r9Rx7yxkORy14WItUQ20skMm+BXsIcFybrePUf4dJ20jOJ3WP/tYvniuq25gTZ3++
	 wdxLFwf0qXwS0AWW8ETdUXWGObHuEFxiflCVsNv5tjvBDDsyznnmaRNyF50tjwuGTH
	 WY5gWR/RPLQmA==
Message-ID: <sashiko-outbox-259143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] HID: steelseries: Fix Arctis 7 (2018) receiver
 lockup on status poll
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Zweber" <codemunkie@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209-arctis7-2018-status-fix-v2-1-931d3a5ada26@gmail.com>
References: <20261209-arctis7-2018-status-fix-v2-1-931d3a5ada26@gmail.com>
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
Date: Wed, 09 Dec 2026 16:08:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: steelseries: send timeout conflated with reply wait timeout
--

commit a4e49ae2f36b1cb3991209311a9bb0bc06697c9f
Author: Ben Zweber <codemunkie@gmail.com>

HID: steelseries: Fix Arctis 7 (2018) receiver lockup on status poll

This commit serializes status polling for the Arctis 7 (2018) by waiting
for the connection status reply before deciding whether to request the
battery level.

> diff --git a/drivers/hid/hid-steelseries-arctis.c b/drivers/hid/hid-steel=
series-arctis.c
> index aa512342782ec..e44e4105738bf 100644
> --- a/drivers/hid/hid-steelseries-arctis.c
> +++ b/drivers/hid/hid-steelseries-arctis.c

[ ... ]

> @@ -102,14 +106,48 @@ static int steelseries_arctis_1_request_status(stru=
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
> +	unsigned long timeout =3D
> +		msecs_to_jiffies(STEELSERIES_ARCTIS_7_2018_REPLY_TIMEOUT_MS);
> +	unsigned long flags;
> +	bool connected;
>  	int ret;
> =20
> +	spin_lock_irqsave(&sd->lock, flags);
> +	if (sd->removed) {
> +		spin_unlock_irqrestore(&sd->lock, flags);
> +		return -ENODEV;
> +	}
> +	reinit_completion(&sd->status_reply);
> +	sd->status_awaiting_reply =3D true;
> +	spin_unlock_irqrestore(&sd->lock, flags);
> +
>  	ret =3D steelseries_send_output_report(hdev, connection, sizeof(connect=
ion));
> -	if (ret)
> +	if (!ret && !wait_for_completion_timeout(&sd->status_reply, timeout))
> +		ret =3D -ETIMEDOUT;
> +
> +	spin_lock_irqsave(&sd->lock, flags);
> +	if (sd->removed)
> +		ret =3D -ENODEV;
> +	else if (ret =3D=3D -ETIMEDOUT && !sd->status_awaiting_reply)
> +		ret =3D 0;	/* The reply came right after the timeout. */
> +	sd->status_awaiting_reply =3D false;
> +	connected =3D sd->headset_connected;
> +	spin_unlock_irqrestore(&sd->lock, flags);
> +
> +	if (ret =3D=3D -ETIMEDOUT)
> +		hid_dbg(hdev, "No reply to connection status request\n");
> +	if (ret || !connected)
>  		return ret;
> =20
>  	return steelseries_send_output_report(hdev, battery, sizeof(battery));

[Severity: Low]
Can steelseries_send_output_report() itself return -ETIMEDOUT and be
confused with a reply wait timeout?

For USB HID devices, hid_hw_raw_request() calls usb_control_msg(), which
returns -ETIMEDOUT when the control transfer times out.  If a 0x14 report
arrives during that window and clears sd->status_awaiting_reply, ret gets
reset to 0 and the battery request is sent despite the failed send.

Even without a concurrent report, a send timeout still triggers the
"No reply to connection status request" debug message although
wait_for_completion_timeout() was never called.  Tracking the wait
timeout in a separate bool would keep the two cases distinct.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-arctis7-20=
18-status-fix-v2-1-931d3a5ada26@gmail.com?part=3D1
