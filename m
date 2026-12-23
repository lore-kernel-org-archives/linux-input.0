Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984855;
	b=dKFUICiJA9bJkeloYsdSYE2QDuIaGMB6r/9xj9XV5KpLTcJPdBrKcxD8Tqxh44sRr9cB
	 URDmGfdzaOgPP1PU7GUB5v5eLz06flfSmamm7qrhifkvE82ipEAlXPqyIX5aZQxqguYjW
	 R7Z+57Ys8isW942Aw0ZnLgBwY8g7rZt50cf39ENf7Am6ebs8kmbtIZeEc5ESgfQflj7xQ
	 mqPnvCIZzJXXVXXeZboA8psXsz53OuT1LolP8RlMteNjD45zakry0ufAAZiP0Wg5WpIL5
	 Glt7qIPXuENoY0KE74F7DdY1IJcSUWCQEcttjudw5JL2sllf5fozPbyagWisvffSMbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=YwV3SluxmXQ4Zmoz2eqg/kjQMq9j2lRYXwmKyjwzsQ8=;
	b=3LS7wIcVqKksSCaBAAv7wH9oQv4cghvZyNi9DRcW8bAClKgG2drMzEbGxvGyWm/iDRib
	 5OqXaojuUi4zPCoVz6R+QV2ws7YJrcPN4NnYFwovti/3w16Ldv3UWNZk0cfoMsGzUnbVC
	 BoGkvk8qb45MvV4Pc4l2U7oOccBIRtXZpUYZwyDBxVK6BThjGhpuTrWz3BW8pEaHtAqtq
	 a35xdOUp2kKEuv2QoFhYqXrCf/B5nG/+aXCOhyHWBQEmbPy1f8bG3JwEpGsn0j//N7cr7
	 4DDmXDGYSwvujupRyMproQvqmXweGwjB4oNyUDEOBFTR0B3TWOJxgRia3d0h/F+x89g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="okj/FLCQ";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6FD606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 00:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okj/FLCQ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59a3761303so217720166b.3
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 16:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797984853; x=1798589653; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YwV3SluxmXQ4Zmoz2eqg/kjQMq9j2lRYXwmKyjwzsQ8=;
        b=okj/FLCQvvTn+X03dYZBhvYh8HspmXSISIRqugTp6cH6tt7TNvJd8v9tr3+5f+0PYb
         dx5qrZxLTHsLwfQ0W3XXrrDsFZ6yMgxKX/UBuTJPVtxz87TDXj6Z4ZuhDF7HiFTTGNz7
         +2Cap8G7ByOBcXjytM3/IpuZ2l+XZofE+f2AYZFF4aeI5VxSBF18XNgAHhU8kHhfve5F
         ViZwA4qdfDVZ410L0sAcDYzgxB58IjhJRs3dA58x7w2SAcQVHvYH3o3Ol0qCY0iSdrbY
         zmI04MkaTcS7COtdmuEpnOpw+l7BpAREf8GFNJRRreBZtcFXanzJkhlhy/GN27Jgc9bI
         fnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984853; x=1798589653;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwV3SluxmXQ4Zmoz2eqg/kjQMq9j2lRYXwmKyjwzsQ8=;
        b=VNq+fcdyX6SD3Xihf256nnFCPTWW+KW/2Qn26tBuyyc/gHljLA/iS+kvQtfMQXe+hh
         kn+CFytpaVTdmoQX6r/4jDrkaPMAbA2mCJdIsq8HeOxUrUNljdcLT1oQ38HHoqfJGvK2
         aAatmX8aO35Ozw3P5gpVLGy8XZHz/c8M4yT9dfmm/lWHefZKZrqvvzBfum9jzXfdYCeq
         oCw7ZUVG/TI13udj7oU+fs3YlG36w8mX9rJvf3LzqjU7ih2ipeKInMDQhyyHnM2P/Dvf
         fn6L+6eJSUUN8tZoDCRo9JFI7a8a5kxnNW1L8IJ6gDfFXBrityWIFMjvwpKjnGupUNbW
         sVKA==
X-Gm-Message-State: AB4q+uFqv+uHv1Q+yY5S8FX0uyizZwf0qptgm4gioo5ez8M0L16t3FV4
	o9x4SLEHhPlHH0HFMtIWTFP85tiZZz1h9UupwvLhLfZeRyd/uWq+O7kKfOKwtrxe
X-Gm-Gg: AZFdTZe4ETmufFqn01qvRRC5qqCtFYWohuHVm5QPVc5Z1HzwNUsnph85IzXOYD8eoPz
	u47Kerg93y5Uhi637B+dxNs6pCShUGIk8+LN2m8T9QW+8oUtpAqupcOovQugIHjFgvpcfIQn+dC
	WpCpmJ9TWO4HkQ6AxSHc53+tSKmaYFwdoC7EhYklbmrs8olcANSok357fDrpDyqzY77tzFO68jH
	Yl+sBM+nRez7ByQHVjCMxMQUO3yV+b1Qu4/SLntJUys5iECudETv+5JewjmOJXlhclr/smCsECJ
	woKOWRsSEKIY9g7DRiAj3v+9gUKqGsd4OSNFo4u4RZfPP3Ewx1+dqumijJoOcOTpcPT0eXDvBlK
	jtrDHmAeqFMzHromvmPsbkoGVc8+fU0AblYQgj7uGqLe6hrBQnupfiUG0RhGUIISUCvjwxvq5zy
	ClP8Lml/F3huA3imK+VRi0qDdFrMlw4uDbZGNvdSLc4b/e6cuOpzR0z9QqU5N7QVWBcJqMzlSIF
	Odmbj4FZINROM4zKMFCIjEd1ogcqQ8nBRf6qzxmYx+KgX2xKgmj3QJ8jWUkxYlCuwc68mEvMDdy
	un4YS8Kd3pZOp5zXGyQVSAwv5rEPmTkPjtW0ZIxo5YYBGqdmmvgRVu6VKQlXPZzrFwaM8Qwa+8E
	Pjq9Xl2oKNW6Mjt1H0Aw=
X-Received: by 2002:a17:907:2d28:b0:c59:9304:eef7 with SMTP id a640c23a62f3a-c59ea804388mr276295466b.19.1797984852920;
        Tue, 22 Dec 2026 16:14:12 -0800 (PST)
Received: from erikslegion.lan (81-224-151-184-no600.tbcn.telia.com. [81.224.151.184])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6327c2sm289408666b.53.2026.12.22.16.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:14:11 -0800 (PST)
From: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 codemunkie@gmail.com
Cc: linux-input@vger.kernel.org, stable@vger.kernel.org,
 Ben Zweber <codemunkie@gmail.com>, Michal Pecio <michal.pecio@gmail.com>,
 Martin Oberleiter <martin.oberleiter@netixx.it>
Subject:
 Re: [PATCH v2] HID: steelseries: Fix Arctis 7 (2018) receiver lockup on
 status poll
Date: Wed, 23 Dec 2026 01:14:10 +0100
Message-ID: <XXJMBm10Sp20CXKb2vvwXg@gmail.com>
In-Reply-To: <20261209-arctis7-2018-status-fix-v2-1-931d3a5ada26@gmail.com>
References: <20261209-arctis7-2018-status-fix-v2-1-931d3a5ada26@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi!

My patch to simply space the requests by 10ms was applied in https://
lore.kernel.org/all/85945779-n7oq-8rss-spo5-47r928004q72@xreary.bet/

However, I think this (Ben's) approach is much better than mine.

Martin Oberleiter also used the same general approach as Ben in https://
lore.kernel.org/all/20261203-arctis7-battery-v2-1-5ea29f516329@netixx.it/ s=
o=20
that's also better than mine.

Martin=E2=80=99s patch has already been independently verified, although Be=
n=E2=80=99s seems=20
slightly more robust, as it protects more of the reply handling with the=20
spinlock and explicitly tracks pending requests.
Anyway, both are great, and both are better than my simple 10ms wait, so=20
either should replace mine.
Both needs rebasing and removing the msleep though.

Cheers,
Erik

On Wednesday, 9 December 2026 16:58:26 Central European Standard Time Ben=20
Zweber via B4 Relay wrote:
> From: Ben Zweber <codemunkie@gmail.com>
>=20
> Requesting the battery level while the headset is not linked to the
> receiver breaks the receiver until it is replugged. Right after
> plug-in, the hub disables the port:
>=20
>   usb usb1-port9: disabled by hub (EMI?), re-enabling...
>=20
> With the headset switched off, the interrupt endpoint starts failing
> at the polling rate:
>=20
>   usb 1-9: input irq status -75 received
>=20
> The connection and battery requests are also sent back to back, so the
> receiver often relabels the connection reply as a battery reply and
> the driver reports 3% battery.
>=20
> Send the connection request, wait for its reply, and request the
> battery level only when the headset is linked.
>=20
> Commit e0d28119a909 ("HID: steelseries: Add support for Arctis Pro
> Wireless") handles a similar problem by waiting a fixed 100 ms between
> the two requests. A fixed delay is not enough here: whether the battery
> request may be sent at all depends on the content of the connection
> reply, so the driver has to wait for that reply.
>=20
> The bug was found and this fix written with an AI coding assistant
> (Claude Code, Claude Opus 5.5).
>=20
> Fixes: 7e749a797282 ("HID: steelseries: Add support for Arctis 7 (2018)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Zweber <codemunkie@gmail.com>
> ---
> Tested on v7.3.6 with an Arctis 7 receiver (1038:12ad, bcdDevice 1.19):
> plug-in and headset power cycles no longer break the receiver, and the
> 3% readings are gone. Applies to hid/for-next.
> ---
> Changes in v2:
> - Arm and clear the reply wait under sd->lock, and complete only an
>   awaited reply, so a late connection reply cannot race
>   reinit_completion() (Sashiko review).
> - Wake a waiting poll in remove() and check sd->removed around the
>   wait, so teardown does not wait out the 500 ms timeout (Sashiko
>   review).
> - v1 was posted three times by mistake; this supersedes all copies.
> - Link to v1:
> https://patch.msgid.link/20261208-arctis7-2018-status-fix-v1-1-a77dfd8573=
87
> @gmail.com ---
>  drivers/hid/hid-steelseries-arctis.c | 50
> +++++++++++++++++++++++++++++++++++- 1 file changed, 49 insertions(+), 1
> deletion(-)
>=20
> diff --git a/drivers/hid/hid-steelseries-arctis.c
> b/drivers/hid/hid-steelseries-arctis.c index aa51234278..e44e410573 100644
> --- a/drivers/hid/hid-steelseries-arctis.c
> +++ b/drivers/hid/hid-steelseries-arctis.c
> @@ -6,6 +6,7 @@
>   *  Copyright (c) 2026 Sriman Achanta
>   */
>=20
> +#include <linux/completion.h>
>  #include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/hid.h>
> @@ -40,6 +41,9 @@ struct steelseries_device {
>  	const struct steelseries_device_info *info;
>=20
>  	struct delayed_work status_work;
> +	/* Guarded by lock; set while request_status waits on status_reply.=20
*/
> +	bool status_awaiting_reply;
> +	struct completion status_reply;
>=20
>  	struct power_supply_desc battery_desc;
>  	struct power_supply *battery;
> @@ -102,14 +106,48 @@ static int steelseries_arctis_1_request_status(stru=
ct
> hid_device *hdev) return steelseries_send_output_report(hdev, data,
> sizeof(data)); }
>=20
> +#define STEELSERIES_ARCTIS_7_2018_REPLY_TIMEOUT_MS	500
> +
> +/*
> + * A battery request while the headset is unlinked breaks the receiver
> until + * it is replugged, and overlapping requests get mixed-up replies.=
 +
> */
>  static int steelseries_arctis_7_2018_request_status(struct hid_device
> *hdev) {
> +	struct steelseries_device *sd =3D hid_get_drvdata(hdev);
>  	const u8 connection[] =3D { 0x06, 0x14 };
>  	const u8 battery[] =3D { 0x06, 0x18 };
> +	unsigned long timeout =3D
> +	=09
msecs_to_jiffies(STEELSERIES_ARCTIS_7_2018_REPLY_TIMEOUT_MS);
> +	unsigned long flags;
> +	bool connected;
>  	int ret;
>=20
> +	spin_lock_irqsave(&sd->lock, flags);
> +	if (sd->removed) {
> +		spin_unlock_irqrestore(&sd->lock, flags);
> +		return -ENODEV;
> +	}
> +	reinit_completion(&sd->status_reply);
> +	sd->status_awaiting_reply =3D true;
> +	spin_unlock_irqrestore(&sd->lock, flags);
> +
>  	ret =3D steelseries_send_output_report(hdev, connection,
> sizeof(connection)); -	if (ret)
> +	if (!ret && !wait_for_completion_timeout(&sd->status_reply,=20
timeout))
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
>=20
>  	return steelseries_send_output_report(hdev, battery,=20
sizeof(battery));
> @@ -195,6 +233,10 @@ static void
> steelseries_arctis_7_2018_parse_status(struct steelseries_device *sd case
> 0x14:
>  		/* 0x03 means that the headset is connected to the=20
transmitter. */
>  		sd->headset_connected =3D data[2] =3D=3D 0x03;
> +		if (sd->status_awaiting_reply) {
> +			sd->status_awaiting_reply =3D false;
> +			complete(&sd->status_reply);
> +		}
>  		break;
>  	case 0x18:
>  		if (!sd->headset_connected)
> @@ -570,6 +612,7 @@ static int steelseries_arctis_probe(struct hid_device
> *hdev, sd->hdev =3D hdev;
>  		sd->info =3D info;
>  		spin_lock_init(&sd->lock);
> +		init_completion(&sd->status_reply);
>  		INIT_DELAYED_WORK(&sd->status_work,
> steelseries_status_timer_work_handler);
>=20
>  		ret =3D hid_hw_start(hdev, HID_CONNECT_DEFAULT);
> @@ -660,6 +703,11 @@ static void steelseries_arctis_remove(struct hid_dev=
ice
> *hdev) if (interface_num =3D=3D sd->info->sync_interface) {
>  		spin_lock_irqsave(&sd->lock, flags);
>  		sd->removed =3D true;
> +		/* raw_event now drops replies; do not leave a status poll=20
waiting. */
> +		if (sd->status_awaiting_reply) {
> +			sd->status_awaiting_reply =3D false;
> +			complete(&sd->status_reply);
> +		}
>  		battery =3D sd->battery;
>  		sd->battery =3D NULL;
>  		spin_unlock_irqrestore(&sd->lock, flags);
>=20
> ---
> base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
> change-id: 20261208-arctis7-2018-status-fix-3cd81e3687f4
>=20
> Best regards,
> --
> Ben Zweber <codemunkie@gmail.com>




