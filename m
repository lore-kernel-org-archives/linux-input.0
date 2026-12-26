Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301715;
	b=NfjlPDLgHSIxQoVoBVHIuxvLb2d/PhDgkzUZ7nDPd/ht7fxG7O4F4Okfg+DxHB+uMchP
	 XBQZMWcXq0V3Fh7G8Uze003R6e4KH52QiWr+vQ0vJDBTfJUB6fu3EWoGf0PaMOVUqhMfR
	 B/tgu+gh9KtodcvMF5IdmOhG42vV9NNiuWCPqLuzCp3pjRdYkftufrnDnP1jYl7v5qd5S
	 VHWPXgBFv8RKTsQ0KNwF3yIHpJ5iTK8X2zSKpi+EZ+Pqz5gnbJLKCsTH5DrPvoP6NaRWS
	 0idUqSRu0fZjkHB7JSLRLNzz/oAJC42uf1bCH6a9N7XcLYEO/EeeA10UEyUW4PHV3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vMmVqzyKillk7av8daNBunCcxQNUF1LcgcU3lVOiBOQ=;
	b=Zifbswcwxb5Pu10pzZvMeATa0I9Z3qI9aBSC/J7q/yqhzSPg71om2+jNAUSTnDy3FsqV
	 cuS2cVV49hD9V57ayKSdNOZxhpLJsJJRCZdL6yz1MoYBAQcM9sfN03XN73yuoZDrpdfRN
	 wa+0ryUQT2UxMeeFKd0lqepkJIc/HOag2BRH2lrq3SsynbI6isw5DXVR4i7LT9ckII+Pz
	 j79ZxNKE+Tn/5r9GqpR7fMk2wS4p2M7rd4z8W9BPXRkV9jdq5BPD5D6P0N9HwxfAZ/VBt
	 zZsIF650hHga9zcS+XeaPk5Rd7sFl5ouxp/YG/wRLhgRljELXrIwLnLg6SkDHzEi8Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yg++2kJ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A18E606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 16:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yg++2kJ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044591F000DA;
	Sat, 26 Dec 2026 16:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798301715;
	bh=vMmVqzyKillk7av8daNBunCcxQNUF1LcgcU3lVOiBOQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yg++2kJ/Z/B73RyG1TW+6UEEACH/YxHKnFCuxnbSGkMwAX36gt3bMKTT73IL7Xse4
	 7eXMt81kLw7zAcP4YmvN1wG2h23071m7Zt27Q8PJbUl1sH5sh6UOCym2NK10vq4aJO
	 4sMKcz7iARg7icb0fMI0Qm8aBX6kJhf9HEmQgrUw7bLvWT2ijeuq7ebcBh/8xv70vU
	 L2fJiZVllttyQ0Y1RVRaELlySI8Zgvbn+7crx8t7rr8Dq/I1LHZsGh5X+0+ucy5IIP
	 1Vr0d7fGtRLly6WRSC9jeOJp9zAm94wEmSdN7nBDpvNJQAkBBgpMNCDy5yOmTWLG2b
	 isc5YfpkfuRsQ==
Message-ID: <sashiko-outbox-289085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: sensor-hub: validate report size in
 sensor_hub_raw_event()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261226160450.1223764-1-congnt264@gmail.com>
References: <20261226160450.1223764-1-congnt264@gmail.com>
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
Date: Sat, 26 Dec 2026 16:15:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: sensor-hub: mid-loop err_unlock in
  sensor_hub_raw_event() corrupts state
--

commit b2937459950d004aa366ae65c1c1ec8afa84fa69
Author: Cong Nguyen <congnt264@gmail.com>

HID: sensor-hub: validate report size in sensor_hub_raw_event()

This commit tracks the remaining report bytes in sensor_hub_raw_event()
and aborts the field loop before accessing ptr if a field size is
negative or exceeds the remaining length.

> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
> index 0e1ae07d118c0..31632cd975229 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c

[ ... ]

> @@ -609,6 +615,8 @@ static int sensor_hub_raw_event(struct hid_device *hd=
ev,
>  					report->field[i]->report_count)/8);
>  		sz =3D (report->field[i]->report_size *
>  					report->field[i]->report_count)/8;
> +		if (sz < 0 || sz > rem)
> +			goto err_unlock;
>  		collection =3D &hdev->collection[
>  				report->field[i]->usage->collection_index];
>  		hid_dbg(hdev, "collection->usage %x\n",

[ ... ]

> @@ -663,10 +672,12 @@ static int sensor_hub_raw_event(struct hid_device *=
hdev,
>  					callback->pdev);
>  		}
>  		ptr +=3D sz;
> +		rem -=3D sz;
>  	}
>  	if (callback && collection && callback->send_event)
>  		callback->send_event(hsdev, collection->usage,
>  				callback->pdev);
> +err_unlock:
>  	spin_unlock_irqrestore(&pdata->lock, flags);
> =20
>  	return 1;

[Severity: Medium]
Can jumping to err_unlock mid-loop corrupt hid-sensor-custom's data_fifo
framing and hsdev->pending state on a truncated multi-field report?

When earlier fields fit in rem and a later field triggers sz > rem, the
earlier iterations have already invoked callback->capture_sample() and
updated hsdev->pending, while goto err_unlock bypasses
callback->send_event().

In hid-sensor-custom.c, hid_sensor_capture_sample() pushes a sample
header claiming the full input_report_size plus partial field bytes into
data_fifo and increments input_report_recd_size.

Because hid_sensor_send_event() is the only place that resets
input_report_recd_size and input_skip_sample, skipping it leaves
data_fifo permanently desynchronized and makes the next valid report
omit its framing header.

Earlier matching fields can also copy partial data into
hsdev->pending.raw_data and advance hsdev->pending.index without
rollback, leaving a stale offset for subsequent valid reports in
sensor_hub_input_attr_read_values().

Validating the total byte size of all report fields against rem before
entering the dispatch loop would reject truncated reports atomically
without partial state updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226160450.1223=
764-1-congnt264@gmail.com?part=3D1
