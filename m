Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490500;
	b=hBxOL/oPtPpjMuUtER9VMnQZmX1s2ivCAqhfxd0Y8BFK7f9Wg+Xuw6Lk56qhPojqP6N6
	 9kMTJJHG5xJI8ZRAPaRj6kPQA39r34YCFrwRd3yFJ4KgT9TghhzEEQ2GBZaqtcJTVEigT
	 L+p6CECyEAbsmbo14l8JpwMIMVLRMtRjUD/bRqsBaoOQG/yV1qbyrmA1JSfbi6ydFqn0m
	 1/Y7wUJLVQC15u36YdnHdY6TaPzXy545vewU4iSGSFhTBCTXG1Xdb/dBGxIkMMX5icxsS
	 4+/E1za+1J8PMoZDgwkMt7/5RJTogcb8sFi4uDZcAWhK4ICK09gD8gi/Dv4/dAVvqFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ctIMbyWpcD7/ioQfj+ywXsSlmcQ20OPvvbvovUjU/kE=;
	b=aN39R4Nb2LZi2LkXUapBATlHI04WfwRv2/Jb7pKZj0dO5vZ+78rDXSHQUMMIjqi7DOX/
	 sy2GN9abmeDUVzWoXmgT8/IVvVArBeuGQilf9gAuSCk0OkhvHLexYDpldEdBjYx/5pwdk
	 WGyjKWlgRggPV3StoxZQC3fY9GCluzNQftVzmRsWaIatyQtjOV3qHT81pZX5XU2rhkjwD
	 efC7Tundg1WB3ulCmhxDJAfKD4meiZWNA2QNeag7mbTCoPJwLoP8Zibw22FMDdF4uLdex
	 zwYEFlGiaKyXVJC36dXZ9I57cTKgbCkhWKThmo6RC5F9o8FEuJLH9FMKXelwFXZKfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+rnBGqe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96485606A327
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 06:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+rnBGqe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9CB1F00936;
	Thu, 17 Dec 2026 06:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490500;
	bh=ctIMbyWpcD7/ioQfj+ywXsSlmcQ20OPvvbvovUjU/kE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C+rnBGqesMLK0pK/v9qVQS1dqH1wVFeN+PzwxWqeru2IDJsdkkwddAdlYKLLY3KU9
	 sJZoIP0qC5Mf2nfG0sAWKwSN9x1UWmyP5wnqUmpK/8RJPoK5zUW0n05vWMHcuR0xw6
	 O94mNJ7RgOnOsHGz2KwpZ5UaXolSSuM7VXUPWJKulBbghObfK0p+o4FIs/TzHoxyfi
	 Wm3H7lQptGnRuWR+Hx6kf7j7OHHt5ZVNoUzdtLvprRNDiB9wYjibsZT7u2pzIhB02D
	 M9LJf5gkN9l7H1cKJs9iagfQqc1joNDbj3oOhzJKejdX7mNFHgZPrjsGIM3B2U9tGA
	 8eOUrxYd3NdBQ==
Message-ID: <sashiko-outbox-274635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: logitech-dj: Always re-enable notifications when
 retrying the query
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hamza Ali" <git@hamza.sh>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261217064058.718508-1-git@hamza.sh>
References: <20261217064058.718508-1-git@hamza.sh>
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
Date: Thu, 17 Dec 2026 06:54:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: logitech-dj: delayedwork_callback() widens rate-limit
  bypass window
--

commit a6a528328efbf05cb53834bbbbdcbd6a2e198e1d
Author: Hamza Ali <git@hamza.sh>

HID: logitech-dj: Always re-enable notifications when retrying the query

This commit unconditionally calls logi_dj_recv_switch_to_dj_mode() before
logi_dj_recv_query_paired_devices() when handling WORKITEM_TYPE_UNKNOWN in
delayedwork_callback(), so receiver notifications are re-enabled even when
djrcv_dev->dj_mode is already set.

> diff --git a/drivers/hid/hid-logitech-dj.c b/drivers/hid/hid-logitech-dj.c
> index bfba7e9b7ec9e..f7201ca795692 100644
> --- a/drivers/hid/hid-logitech-dj.c
> +++ b/drivers/hid/hid-logitech-dj.c
> @@ -931,9 +931,13 @@ static void delayedwork_callback(struct work_struct =
*work)
>  		logi_dj_recv_destroy_djhid_device(djrcv_dev, &workitem);
>  		break;
>  	case WORKITEM_TYPE_UNKNOWN:
> -		if (!djrcv_dev->dj_mode)
> -			logi_dj_recv_switch_to_dj_mode(djrcv_dev, 0);
> -
> +		/*
> +		 * dj_mode only means the write was sent without error.
> +		 * Behind a KVM the receiver's notification flags were found
> +		 * cleared anyway, so the query below produced no
> +		 * device-connected reports.
> +		 */
> +		logi_dj_recv_switch_to_dj_mode(djrcv_dev, 0);
>  		logi_dj_recv_query_paired_devices(djrcv_dev);
>  		break;

[Severity: Medium]
Can calling logi_dj_recv_switch_to_dj_mode() unconditionally here widen the
window for incoming reports to saturate djrcv_dev->notif_fifo and bypass
the 2/sec query rate limit?

Previously, when djrcv_dev->dj_mode was already set, delayedwork_callback()
entered logi_dj_recv_query_paired_devices() directly and updated
djrcv_dev->last_query =3D jiffies before issuing USB traffic.  Now
logi_dj_recv_switch_to_dj_mode() runs first, blocking in
hid_hw_raw_request() (and msleep(50) on recvr_type_dj) while last_query
remains stale.

Because logi_dj_recv_queue_unknown_work() only checks last_query without
updating it, unhandled reports from moving a paired mouse repeatedly pass
the rate limit and fill all 8 slots of notif_fifo:

kworker                             <softirq>
delayedwork_callback()
  logi_dj_recv_switch_to_dj_mode()
    msleep(50) / hid_hw_raw_request()
                                    logi_dj_recv_queue_unknown_work()
                                      time_before(..., last_query + HZ/2)
                                      kfifo_in(notif_fifo, ...)  (x8)
                                    logi_hidpp_recv_queue_notif()
                                      kfifo_in(notif_fifo, ...) <-- dropped
  logi_dj_recv_query_paired_devices()
    last_query =3D jiffies

Once notif_fifo is full, kfifo_in() silently drops genuine device-paired
and device-connected notifications because its callers ignore the return
value, breaking enumeration in the KVM recovery path.  In addition,
delayedwork_callback() re-schedules itself for every queued duplicate
without re-checking last_query, running up to 8 back-to-back blocking
switch-and-query cycles on system_wq.

Updating djrcv_dev->last_query =3D jiffies inside
logi_dj_recv_queue_unknown_work() under djrcv_dev->lock (and synchronizing
the write in logi_dj_recv_query_paired_devices() with djrcv_dev->lock)
would close this window and avoid the unsynchronized access to last_query.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217064058.7185=
08-1-git@hamza.sh?part=3D1
