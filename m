Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198109;
	b=DCbsBAJp9rDDKMYsxxZ3dLKYjBwAAZY2YBCiFjksnxGoqDUPnjtEhZHLfpgR248SPGdi
	 69HXf22c5C61eUnVka3c4ezFqJNMS5jzi6uaP8GhZqiP1LFVOjYTdOil5bfxiWDySkEyL
	 fxa6TKD9BihcUJbfrRTh1IEiFAMOvLRo7Sb3WEqqkwy2x3SmMZty5KJFvaVdbj+tPN7qo
	 HlJWEa1keuxZ9PFlT2GWpFCPzbguzkjp6r1kM0yTBTalHZELOZA3/ypeuYUCUKSTga1Vp
	 1dlpVg/Il53tyXhwrbivEY3+f19wuZP4SUv7L4K0RVfUkZ1ZUt/S2NQQz4HXXxfuz7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=um4vEweZ1oK1WgE+Nx/OGFt251p7pvXdUQ+by1ij/FE=;
	b=tujtFMaQDfM7eX66cZLulWXAUZsRlyrNNvO8+ZdF3VYwbHR0nj9qbs7s1jGaEGemKth1
	 di9FC8d2GCXUIXf8YucMqyDHbPJvg4wFsD/wqfsFb8mY/fFdYQUcc4xev1DQrgYQrq4iE
	 4s6IRg3iJHHkF4xHX9Tm+lgvLtoDVBf+bplqHJp4Od96WW3EG6MdXWUk3Kj6Bst3juXBR
	 6MX9v1r8oa7sAKJGnFLRjsIW6avYqNy4eBKCDaQWmZFwEjeeR2vMIEO3dGe/c6SbFjPE5
	 LrZ54JUvkrt/2+g8wUkU0zGeeJto3r0rzg3KXcWyD7f/2SQGFzQv5jIpLRwApUD6kAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDjxf1xz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11171606A327
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 11:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDjxf1xz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EF3B1F000DA;
	Fri, 25 Dec 2026 11:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198108;
	bh=um4vEweZ1oK1WgE+Nx/OGFt251p7pvXdUQ+by1ij/FE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XDjxf1xz1mzi9fqN0LfLToRX5dOKRD4fXWmONJ4p893fUdvjHx6vGhbocC9w/7ySO
	 qAmUhiaTlTWKiBNkdb0qL2IVpAwmebFT26rBE+Ut0dbfzCKb2MLxlBQebYkRHEdxW3
	 BsG0n0/ERowygKxOnfPObDNx25ks3hNk3e5A6oqwZ9I0pm0REQqqx6HJhZX3nCXumq
	 3pzwmKfGvu4SCpFSdfdmVl/4xYAaLWk3/AVxCKK4ln+YGeSB4xcxZCg4+oh7/oRzQd
	 lAv7+Qk62f9ZrniyBBB3T8KiCJvyRUhj6n+pmCHDNEopi43vanh+54yZdzTKv42sCi
	 n57JLC31rNlng==
Message-ID: <sashiko-outbox-288191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] HID: lenovo: add Fn+F7 display switch support for
 X13 Folio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vishnu Sankar" <vishnuocv@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261225111710.7861-1-vishnuocv@gmail.com>
References: <20261225111710.7861-1-vishnuocv@gmail.com>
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
Date: Fri, 25 Dec 2026 11:28:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: lenovo: report 0x15 handler in lenovo_raw_event() not
  scoped to X13
--

commit c57d1fd38de80b890b2d0893debf2e8037166d8c
Author: Vishnu Sankar <vishnuocv@gmail.com>

HID: lenovo: add Fn+F7 display switch support for X13 Folio

This commit configures the ThinkPad X13 Folio keyboard via feature report
0xa4 to send Fn+F7 as a dedicated 0x15 HID report and maps it to
KEY_SWITCHVIDEOMODE, restoring the mode on resume.

> diff --git a/drivers/hid/hid-lenovo.c b/drivers/hid/hid-lenovo.c
> index c53e2143c6c70..d9bae25f48a8a 100644
> --- a/drivers/hid/hid-lenovo.c
> +++ b/drivers/hid/hid-lenovo.c

[ ... ]

> @@ -933,11 +969,22 @@ static int lenovo_raw_event(struct hid_device *hdev,
>  	 * Lenovo TP X12 Tab KBD's Fn+XX is HID raw data defined. Report ID is =
0x03
>  	 * e.g.: Raw data received for MIC mute is 0x00020003.
>  	 */
> -	if (unlikely((hdev->product =3D=3D USB_DEVICE_ID_LENOVO_X12_TAB ||
> -		      hdev->product =3D=3D USB_DEVICE_ID_LENOVO_X12_TAB2 ||
> -		      hdev->product =3D=3D USB_DEVICE_ID_LENOVO_X13_TAB) &&
> -		      size >=3D 4 && report->id =3D=3D 0x03))
> -		return lenovo_raw_event_TP_X12_tab(hdev, get_unaligned_le32(data));
> +	if (unlikely(hdev->product =3D=3D USB_DEVICE_ID_LENOVO_X12_TAB ||
> +		     hdev->product =3D=3D USB_DEVICE_ID_LENOVO_X12_TAB2 ||
> +		     hdev->product =3D=3D USB_DEVICE_ID_LENOVO_X13_TAB)) {
> +		/* Existing 0x03 vendor hotkeys (8-byte). */
> +		if (size >=3D 4 && report->id =3D=3D 0x03)
> +			return lenovo_raw_event_TP_X12_tab(hdev,
> +				get_unaligned_le32(data));
> +
> +		/* Dedicated-mode display-switch (F7): 3-byte 0x15 report. */
> +		if (report->id =3D=3D 0x15 && size >=3D 3) {
> +			u8 pad[4] =3D { data[0], data[1], data[2], 0 };
> +
> +			return lenovo_raw_event_TP_X12_tab(hdev,
> +					get_unaligned_le32(pad));
> +		}
> +	}

[Severity: Low]
Should the report->id =3D=3D 0x15 check also be gated on
hdev->product =3D=3D USB_DEVICE_ID_LENOVO_X13_TAB?

Probe, resume, and lenovo_input_configured() all scope the dedicated Fn+F7
mode and KEY_SWITCHVIDEOMODE capability to USB_DEVICE_ID_LENOVO_X13_TAB.
Here, report 0x15 is also intercepted for USB_DEVICE_ID_LENOVO_X12_TAB and
USB_DEVICE_ID_LENOVO_X12_TAB2, and lenovo_raw_event_TP_X12_tab() handles
TP_X12_RAW_HOTKEY_FN_F7 unconditionally.

If an X12 keyboard emits a 0x15 report starting with 0x15, 0x08, 0x00,
lenovo_raw_event() suppresses generic HID processing and reports
KEY_SWITCHVIDEOMODE on an input device without that keybit, so the input
core drops the event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225111710.7861=
-1-vishnuocv@gmail.com?part=3D1
