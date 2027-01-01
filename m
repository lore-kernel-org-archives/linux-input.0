Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814154;
	b=Z/el9S9PVXd82AgGmFtoEdjPfRubtMUQMztkJNFzeC+RE6pA5Vf3bPuoQ0KiWDL6muQW
	 sjx1QYOLUBXdbUR1c5ehrY9ATzlaflflVphHHbt6HKLwtw+2BuJ6qdRcYQ9QOP05Xc2Ml
	 M0O5ze8yl+0gSgXFUfie++pn7L1EdBAig4oNXsjuzX6/v3WJVCHBnvg/IVG2dYdGWTEqe
	 ady7vZmsWPbx2fJXBcNA/UO6pvZA1qDhY7oeID/aTv2KTiczIBOEuWgZ8OP3h+meAhQsJ
	 jLo04fAyMK2mEVLcN09i1KPzyHAwNU6W/RR8bBGUlRBmnjoDf4OPCMVH6qzAJY4/JGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814154;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BoavRVmMrZ1OoiII8+SGfCSYdzkkY4leVCKz4U/iv0w=;
	b=OXVx4gUTpukBiF9Ultez0ohQyJcfHgqNdg03kZ4rcGErWfeqv2GzPDBVBcE/rH4a0fY5
	 7M1hKZQNsogs3F15RrQEL9tiPHShphnr8uhTiQ8l+WZQn0ijakMJGBmOCXUVhnAovjhh+
	 FmgQ3EfsWigoMxsEB0hcfhP0VZVFQzPTb2/FWc4CdokMOtwNjYe8xXirjPwf44a2kpsBe
	 KgR/ktMW8fXf3S/02V4j2FlQds5ds7fc2NbAO6Gub/RwQUDHoSJ6Nb6u8G0att/TYR25c
	 i5AQEL+N+wSEb7t6u01+Pl/VGnhO81af8urXmsuEOQDjJ3ujgl8tA3VAGFZ0JCGk+sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoGk+vl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7992606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoGk+vl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BBCA1F000C4;
	Fri,  1 Jan 2027 14:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798814154;
	bh=BoavRVmMrZ1OoiII8+SGfCSYdzkkY4leVCKz4U/iv0w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JoGk+vl8nHmTnYzwmGKefGz/nLLMAaryXxcg15pusdTgA0e2orUVhZlcOMwPxcUbu
	 3zKA0iG4n7SwCrop/z6TZVoGv22q+UuoX2LUrpEEX2xiUdg1eVO1GBTmuhP7CsRbP7
	 5m8paSqPg9zb9xB137MBiiEdSqHpLJUqMzqqAjPpDosP8ATJyy9M6IMuGEHkLv4EV/
	 8pgQvWdJSMc/Qww60SKJAYW88fU2e2CHxrnb0d4tB39pZMLIdV7wSkMj3u6wkFra6t
	 Dl07ytj1hOBEs2j4yXQGH+6ndPqwuWmFyt/RtZ/tef6suMqrXuM/xiSKvhVyyNgbvE
	 8dOr+Ut2hIYuQ==
Message-ID: <sashiko-outbox-294779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] HID: logitech-hidpp: add native touchpad support
 for K400 Plus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitriy Geels" <dmitriy.geels@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101140911.72570-4-dmitriy.geels@gmail.com>
References: <20270101140911.72570-1-dmitriy.geels@gmail.com>
 <20270101140911.72570-4-dmitriy.geels@gmail.com>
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
Date: Fri, 01 Jan 2027 14:35:53 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: logitech-hidpp: hidpp_connect_event() misses slot
  release on reconnect
- [Medium] HID: logitech-hidpp: wtp_raw_event() spurious check breaks
  multi-packet frames
- [Medium] HID: logitech-hidpp: disconnect sync commits partial
  multi-packet MT frames
- [Medium] HID: logitech-hidpp: missing acquire/release ordering for
  wd->input
--

commit 77d8d3825aaeac01737842017b16c2c2c58f7db6
Author: Dmitriy Geels <dmitriy.geels@gmail.com>

HID: logitech-hidpp: add native touchpad support for K400 Plus

This patch adds a HIDPP_QUIRK_CLASS_KBD_WTP quirk for the Logitech K400
Plus to expose its integrated touchpad as a separate multitouch input
device using HID++ TouchpadRawXY reports while keeping the keyboard and
physical buttons on the original HID input.

> diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-=
hidpp.c
> index d911f431b514b..3bec72ca6307c 100644
> --- a/drivers/hid/hid-logitech-hidpp.c
> +++ b/drivers/hid/hid-logitech-hidpp.c

[ ... ]

> @@ -3108,7 +3136,16 @@ static int wtp_raw_event(struct hid_device *hdev, =
u8 *data, int size)
>  			return 1;
>  		hidpp_touchpad_raw_xy_event(hidpp, data + 4, &raw);
> =20
> -		wtp_send_raw_xy_event(hidpp, &raw);
> +		if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) {
> +			/* Keep empty frames so the last contact can be released. */
> +			if (raw.spurious_flag && raw.finger_count)
> +				return 0;
> +
> +			guard(spinlock_irqsave)(&wd->frame_lock);
> +			wtp_send_raw_xy_event(hidpp, input, &raw);
> +		} else {
> +			wtp_send_raw_xy_event(hidpp, input, &raw);
> +		}
>  		return 0;
>  	}

[Severity: Medium]
Can dropping individual spurious packets here break multi-packet frames?

Each TouchpadRawXY report carries at most two fingers, so a frame with
more than two contacts spans multiple packets.  In wtp_send_raw_xy_event(),
a non-final packet (!end_of_frame with finger_count > 2) calls
input_mt_report_slot_state(), stamping slot->frame =3D mt->frame without
calling input_mt_sync_frame().

If the trailing end_of_frame packet is then dropped because
raw.spurious_flag is set, mt->frame is never incremented.  Even when the
next report is an empty release frame, __input_mt_drop_unused() skips
slots whose slot->frame matches mt->frame, committing those contacts as
stuck active instead of releasing them.  Conversely, dropping a non-final
packet while processing the trailing packet lets INPUT_MT_DROP_UNUSED
prematurely lift the contacts from the dropped packet.

[ ... ]

> @@ -4501,6 +4556,17 @@ static void hidpp_connect_event(struct work_struct=
 *work)
>  	ret =3D hidpp_root_get_protocol_version(hidpp);
>  	if (ret) {
>  		hid_dbg(hidpp->hid_dev, "Disconnected\n");
> +		if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) {
> +			struct wtp_data *wd =3D hidpp->private_data;
> +
> +			if (wd->input) {
> +				guard(spinlock_irqsave)(&wd->frame_lock);
> +				/* An empty frame releases all unused slots. */
> +				input_mt_sync_frame(wd->input);
> +				input_sync(wd->input);
> +			}
> +		}
> +
>  		if (hidpp->battery.ps) {
>  			hidpp->battery.online =3D false;
>  			hidpp->battery.status =3D POWER_SUPPLY_STATUS_UNKNOWN;
> @@ -4510,7 +4576,50 @@ static void hidpp_connect_event(struct work_struct=
 *work)
>  		return;
>  	}

[Severity: Medium]
Will a single input_mt_sync_frame() release active slots if the keyboard
disconnects mid-way through a multi-packet (>2 finger) frame?

wtp_raw_event() acquires wd->frame_lock per packet rather than per frame.
If the link drops after a non-final packet has already stamped
slot->frame =3D mt->frame via input_mt_report_slot_state(),
__input_mt_drop_unused() treats those slots as used and leaves them
active, so this sync commits the partial-frame contacts as pressed while
disconnected.

Compare with input_mt_release_slots() in drivers/input/input-mt.c, which
advances mt->frame before dropping unused slots (or explicitly release
each active slot before calling input_mt_sync_frame()).

> -	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
> +	if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) {
> +		struct wtp_data *wd =3D hidpp->private_data;
> +
> +		if (!wd->input) {
> +			ret =3D wtp_get_config(hidpp);
> +			if (ret) {
> +				hid_err(hdev, "cannot get WTP config: %d\n", ret);
> +				return;
> +			}

[ ... ]

> +			ret =3D input_register_device(input);
> +			if (ret) {
> +				hid_err(hdev,
> +					"cannot register touchpad input device: %d\n",
> +					ret);
> +				input_free_device(input);
> +				return;
> +			}
> +
> +			WRITE_ONCE(wd->input, input);
> +		}

[Severity: Medium]
Is WRITE_ONCE() here sufficient to order the wtp_get_config() stores
before wtp_raw_event() observes wd->input?

hid_device_io_start() is already active when hidpp->work runs, and
wtp_get_config() populates wd->mt_feature_index, wd->y_size, wd->flip_y,
and wd->area_range without holding wd->frame_lock.  Because
wtp_raw_event() loads those fields via wd rather than through input,
READ_ONCE(wd->input) only creates a control dependency that does not
order subsequent loads on weakly ordered architectures:

CPU0 (hidpp_connect_event)        CPU1 (wtp_raw_event)
wtp_get_config()
  wd->mt_feature_index =3D ...
  wd->y_size =3D ...
input_register_device(input)
WRITE_ONCE(wd->input, input)
                                  input =3D READ_ONCE(wd->input)
                                  wd->mt_feature_index  <-- may see 0

A concurrent REPORT_ID_HIDPP_LONG packet can see a non-NULL wd->input
alongside stale zero configuration fields, dropping reports or producing
corrupted coordinates.  Pairing smp_store_release(&wd->input, input) here
with smp_load_acquire(&wd->input) in wtp_raw_event() avoids this race.

> +
> +		ret =3D wtp_enable_raw_mode(hidpp);
> +		if (ret)
> +			return;
> +	} else if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {

[Severity: Medium]
Should stale active MT slots also be released on this reconnect path when
wd->input is already registered?

In hidpp_raw_hidpp_event(), both disconnect and reconnect notifications
coalesce onto schedule_work(&hidpp->work) without tracking link loss.  If
the K400 Plus powers off or resets mid-gesture and reconnects before
hidpp_connect_event() calls hidpp_root_get_protocol_version(), that probe
succeeds and skips the disconnect branch.  Execution then reaches
wtp_enable_raw_mode() without clearing previously active slots on
wd->input, leaving contacts stuck down until the next touch frame (or
indefinitely if wtp_enable_raw_mode() fails).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101140911.7257=
0-1-dmitriy.geels@gmail.com?part=3D3
