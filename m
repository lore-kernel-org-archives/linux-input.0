Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757280;
	b=DIyNQ9vpu5c4Y5iY50lp8PMKyD0Wx2ZuR3bH9Yw9EmxHFdlGbTlog6kkPFQverZDAVGQ
	 OJDxdjmYmoJfEaqIcU7up+yAG6xIx/xvn/Lr3mtuXXGi0qXeUqzqPGYVmqz1FRlPcUWCF
	 DWqkFvFsfTXOQ7A/p6fYmJQFaAA24315xoXO5ccp3DM0QzC6toUpSpI2MmOdCTmNf3PQX
	 37nmxrct3lJMpkgulTkN1YHqZ7JrwFiQ5FY0vbHtdoPej2GtzXwgAvOlrm5f/tk1Pj7u7
	 exxG8CvHuQrQsC25/kerut1vwcpDsFeuIl5jXshi8RaC/pVB1AUjikpPOTlL+HWl1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HO76+lSWCtYV349v0mVw++EBQ07Mvt+psFFVly2SqVw=;
	b=BeKNQuD0dCLB/p/so5WZ14ugUe8iECNU+HD1zqEppcHGWdxbuCzFNiWnP/oNDXCh2fuw
	 VxtFeDL4HtBcqDwGjzwNfxj0siNSk4LgD3V4C6PUWt7L2AwKOepzoURb5a4gxybRUpSSv
	 L6tunufti4X1joOrWhSDpIHhJWNy+c5KHZQDHY836UdcXckd2FaCfCtD4Ss3Mrep6g5oG
	 upvedwwiIgEnT3bM+U6znOxSxAbHk81Ba4brsICHXZKflJZc8udNMj2I24AUqmpS5dpYK
	 HFEO1klkxOFAX07eJQNPtZltdoMyqN95NtqhdjDDFX1s31mT0TGAOBUXpE0YD33ti+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAVqLzDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A63606A31A
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 09:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAVqLzDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0AB1F000D9;
	Sun, 20 Dec 2026 09:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757279;
	bh=HO76+lSWCtYV349v0mVw++EBQ07Mvt+psFFVly2SqVw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CAVqLzDQkzfj919fGm41vm6bbGVZ3jWYZaVOhNTqNOccupa2WDw7Vrpi2jCSq9n5h
	 XgZGoND9iObzJ3jpcaCPxkAC87ajbUoVnmu3J3ZXl8AObqz0jiYH2EcXZ3M6qzpKAI
	 7HDUWy4sywRh6m7QdMFDDlhUePCdg2tsf/t897zNXtlR6gSv6zYycEIeqSuTM7m2Fc
	 SpLrBUTNf8ER/nTVCuMQvk9irHuxB2Gwae9URnACTMSmKtBtTPmi1D9YE42ehxt+mh
	 hgNEr8Tmoat9TT9orb7MeJcfdCfj5qDsFPb66ySUErpwH2tZ/YCxknbCp7cpWoeyAX
	 nTpyNjS1gxX+A==
Message-ID: <sashiko-outbox-280192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] HID: asus: check drvdata->input in asus_raw_event()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kaixuan Li" <kaixuanli0131@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <179775657898.1401462.14078411280509014962@gmail.com>
References: <179775657898.1401462.14078411280509014962@gmail.com>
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
Date: Sun, 20 Dec 2026 09:01:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: asus: asus_raw_event() guard blocks tp_kbd_input KEY_F21
  events
- [Low] HID: asus: report 0x5d falls through to LED filter in
  asus_raw_event()
--

commit de732a4208103302f2c59a257296885753536a12
Author: Kaixuan Li <kaixuanli0131@gmail.com>

HID: asus: check drvdata->input in asus_raw_event()

This commit guards the asus_report_input() and asus_e1239t_event() calls
in asus_raw_event() with a check that drvdata->input is non-NULL and
HID_CLAIMED_INPUT is set.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index e41874df54003..f29849573a00d 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -554,10 +555,13 @@ static int asus_raw_event(struct hid_device *hdev,
>  	if (drvdata->battery && data[0] =3D=3D BATTERY_REPORT_ID)
>  		return asus_report_battery(drvdata, data, size);
> =20
> -	if (drvdata->tp && data[0] =3D=3D INPUT_REPORT_ID)
> +	/* As in asus_probe(): input may be NULL, or freed if not claimed */
> +	has_input =3D drvdata->input && (hdev->claimed & HID_CLAIMED_INPUT);
> +
> +	if (drvdata->tp && data[0] =3D=3D INPUT_REPORT_ID && has_input)
>  		return asus_report_input(drvdata, data, size);

[Severity: Low]
When has_input is false, does this let report 0x5d fall through to the
FEATURE_KBD_LED_REPORT_ID1 filter below?

INPUT_REPORT_ID and FEATURE_KBD_LED_REPORT_ID1 are both 0x5d, so the
fallthrough hits the LED echo check and returns -1.  In
__hid_input_report(), a negative return skips hid_report_raw_event() and
drops the report from hidraw and any other consumers.

Returning 0 inside the if (drvdata->tp && data[0] =3D=3D INPUT_REPORT_ID)
branch when !has_input would avoid this.

> =20
> -	if (drvdata->quirks & QUIRK_MEDION_E1239T)
> +	if ((drvdata->quirks & QUIRK_MEDION_E1239T) && has_input)
>  		return asus_e1239t_event(drvdata, data, size);

[Severity: Low]
Can gating asus_e1239t_event() on drvdata->input silently drop KEY_F21
events on a Medion E1239T touchpad?

Under HID_QUIRK_MULTI_INPUT, asus_input_configured() sets
drvdata->tp_kbd_input for E1239T_TP_TOGGLE_REPORT_ID independently of
drvdata->input.  In asus_e1239t_event(), the KEY_F21 path only uses
drvdat->tp_kbd_input, so omitting INPUT_REPORT_ID now drops KEY_F21.

Checking hdev->claimed & HID_CLAIMED_INPUT here and checking
drvdat->input in the mute-key branch of asus_e1239t_event() (as the
KEY_F21 branch already does for drvdat->tp_kbd_input) would guard both
pointers without coupling them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179775657898.140146=
2.14078411280509014962@gmail.com?part=3D1
