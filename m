Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930324;
	b=RgKFYai3E/q6LEEBd7zQ4iBD2d4Rx+0kzZBHZVXPpoisB6U6q5nSRpCArof4EK4jwVzA
	 4nXtu27aTrH2o9dq8QaLNpsYnuX24tXfkmS5eHtIGduz6UDGmxuMrO7VnO3poFxfkENwa
	 Ylj4CoF9PA8j6pXbeA5RebZz8uBInuaksfRIvNws3PGygksd5fkSiQbaq8Hcn3Ntov3Li
	 GBqFYASWvRUTljJ7aigwm0LzyheCEAqQkzBNqjbyghvsJkDaqaCZWaRPRcOWKRWX89qW4
	 1E37TOKGWd1x9vepqBf1S6Dv8zB+gXAjEC95mol+YasTV/K1J9XlbWwiwtuoMzMw8ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a2ybNWKegGojvz4iSdroTKaCxCWRxJgznAvV80YGZMo=;
	b=PnB9ViVNZe5hXLpqQuezJwf1DyJkLSdVcg8xOfLqHKN8tteFoUWO4/qWQVJnFcbWCYmg
	 HHtuzEIfazCqHBd3wmb/eh3CA3VrxrdouS4bzAylo7c7ErBVUFcQu/5t87yyu7JW/7ljY
	 GptjvrghSxedHSBMX+YK8L53gfNYKMH7Wybu1LGLWa1xsTLqlLklmBUUTqz7lSdTreLmM
	 Myk883SCE92gfpKNMkCPENPbA/mEXzY3Ira9a2ihQZvtOBUUiznXi5ssIhsGJ3sKyorhx
	 voTR7sUXxXx/iGc2Df9nGO/3JNsyC+sWsAraGbl9WW1/xv5PRs9HMNblVwTHT1LITnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcsppVVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A07C606A32E
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcsppVVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861271F00A04;
	Thu, 10 Dec 2026 19:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930323;
	bh=a2ybNWKegGojvz4iSdroTKaCxCWRxJgznAvV80YGZMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FcsppVVxQb6wlLpIV5Ahy2e3TxATUMQU/h/OMDmBYWiajYyJ3pCX6XUoVDFxgFoJX
	 +WdoDMTMEn/1KFOG9cAX3Slu8giZn7TfM5Gsmuo0mlXy/yqppDtJAZjAckq+XFgz9N
	 bA+tVWuOzS7K1SdK8S76iYEVYlyIMlVBn8gsulVoU/X1aSsc+6FH/OMfv7asU8cKtM
	 Jq4ZiopI6gn5yyoig9L0N3MBTe6nXxeQHSbqCcnxSjSdaeW6MfKnQYD6EiQEf8/Q3r
	 p0izzOUbfIhE5MQDxCWOVgRhUkOynHotvMF0wTGPXz9SghFYy3RLuP1WFkUN24CFfJ
	 XLdB/GWCPgCIA==
Message-ID: <sashiko-outbox-261907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/15] HID: haptic: Decouple from hid-multitouch and
 support other devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rong Zhang" <i@rong.moe>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-hid-haptic-kmod-v8-12-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
 <20261211-hid-haptic-kmod-v8-12-5cdd4ade6c42@rong.moe>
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
Date: Thu, 10 Dec 2026 19:18:43 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: haptic: hid_haptic_check_prerequisites() only checks
  first report in hi
- [Medium] HID: haptic: hid_haptic_check_prerequisites() ignores
  HID_QUIRK_MULTI_INPUT
- [Medium] HID: haptic: driver-chosen input_dev skips
  manual_trigger_report app check
--

commit b21ea4d472c67f208856d17f35c9b4642eacc8d2
Author: Rong Zhang <i@rong.moe>

HID: haptic: Decouple from hid-multitouch and support other devices

This commit decouples hid-haptic from hid-multitouch so it can bind to
other haptic HID devices by falling back to matching the report
application or the first hid_input when no driver selects an input_dev.

Link: https://usb.org/sites/default/files/hutrr63b_-_haptics_page_redline_0=
.pdf [1]
Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-g=
uidelines/input-haptics-implementation-guide [2]
Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-g=
uidelines/haptic-pen-implementation-guide [3]

> diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> index 45034a38a6c5f..5d736d9a9c678 100644
> --- a/drivers/hid/hid-haptic.c
> +++ b/drivers/hid/hid-haptic.c

[ ... ]

> @@ -551,14 +552,54 @@ static int hid_haptic_check_prerequisites(struct hi=
d_device *hdev,
>  	    !haptic->manual_trigger_report)
>  		return -ENOENT;
> =20
> -	if (IS_ERR_OR_NULL(haptic->input_dev))
> -		return PTR_ERR(haptic->input_dev) ?: -EXDEV;
> -
>  	/* Check the prerequisites only. */
>  	if (!hi)
>  		return 1;
> =20
> -	if (haptic->input_dev =3D=3D hi->input)
> +	/*
> +	 * Honor the HID driver's choice.
> +	 *
> +	 * If the driver didn't choose an input device or failed its
> +	 * prerequisites check, initialize the haptic device without the
> +	 * integration with the driver.
> +	 */
> +	if (IS_ERR_OR_NULL(haptic->input_dev))
> +		haptic->input_dev =3D NULL;
> +	else
> +		return haptic->input_dev !=3D hi->input;

[Severity: Medium]
Can hid-multitouch hijack haptic->input_dev when the haptic controller
belongs to a different application on a composite device?

On a device with a force-sensing touchpad and a haptic stylus under
HID_DG_PEN, hidinput_connect() maps input reports before output reports.
mt_touch_input_mapping() -> __hid_haptic_check_pressure_unit() then claims
haptic->input_dev for the touchpad before manual_trigger_report is set.

Because this branch honors haptic->input_dev unconditionally, the stylus
FF device gets attached to the touchpad with INPUT_PROP_PRESSUREPAD set,
leaving the stylus without haptic feedback.

Checking that the haptic reports belong to HID_DG_TOUCHPAD or
HID_HP_SIMPLECONTROLLER before letting hid-multitouch claim
haptic->input_dev would prevent this.

[ ... ]

> +	if (haptic->manual_trigger_report->application !=3D HID_HP_SIMPLECONTRO=
LLER &&
> +	    (hdev->quirks & HID_QUIRK_INPUT_PER_APP) && hdev->maxapplication > =
1) {

[Severity: Medium]
Should this condition also check HID_QUIRK_MULTI_INPUT?

hidinput_connect() also creates separate hid_input devices per report ID
when HID_QUIRK_MULTI_INPUT is set, and drivers such as hid-multitouch
(with MT_QUIRK_FORCE_MULTI_INPUT) clear HID_QUIRK_INPUT_PER_APP while
setting HID_QUIRK_MULTI_INPUT.

On those multi-application devices, this falls through to list_is_first()
and attaches a Collection Logical haptic actuator to the first, unrelated
input device instead of the one matching manual_trigger_report->application.

> +		struct hid_report *report =3D
> +			list_first_entry(&hi->reports, struct hid_report, hidinput_list);
> +
> +		/*
> +		 * Some drivers manipulate hi->application and could potentially
> +		 * cause double input devices for the same CA. If this is the
> +		 * case, the second one usually has nothing to do with the
> +		 * driver's input, so choose the first one instead by matching
> +		 * the original application usage from the report.
> +		 */
> +		if (report->application =3D=3D haptic->manual_trigger_report->applicat=
ion)
> +			return 0;

[Severity: Medium]
Does checking only list_first_entry(&hi->reports, ...) miss haptic
controllers in applications that are merged into another hid_input?

hidinput_match_application() appends HID_GD_SYSTEM_CONTROL and
HID_CP_CONSUMER_CONTROL reports onto an existing HID_GD_KEYBOARD
hid_input, behind its first report.  A Collection Logical haptic
controller there will never match here, so FF is never initialized.

Iterating over hi->reports with list_for_each_entry() to match
report->application would handle merged applications as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-hid-haptic=
-kmod-v8-0-5cdd4ade6c42@rong.moe?part=3D12
