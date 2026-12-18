Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629649;
	b=PbciGENQyNyVmZyMZiIYU6NgOh/1bkviue4kAYkcq7mBb61SLoVIm55Q8+4a+TqzGi1b
	 uhHODxEN8lfTnlEJRB+B0O3byJXnzZr6qGSuTYKARxZOLuBczsOF+j4Rs/R/5YNZIzvMa
	 3Rl9YKUFKWrpkqFgr9ujE1ZUBkVDgavZuwvtpVdA+A35xYkCA4bdbNR/7YMzVxD1aBIGY
	 LN1EYikW1D0n5+6g4YQNrL2TQE/12zKuG6TulJ2BD/pA3jcOn8Elgq8A+lrLYDaG8qCO/
	 /652pbLh+wuvtwMFpTdMwzgcGJmb6E8AuYW7Tu6GojtkOJYmNJXeg9tjgBsaYBFMiVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tiZFsVaXJnZlxAv8E8/KB7qVdi0letBjdQ6a51puev4=;
	b=zg2FcgVyPhho6cfsDGK1t519N/BQC64db+7RE9Zxws0rjlfstgyk6iHn5NWnZrPHxNPP
	 0W/ocaBaMPDNXKa2DAJHMfdyPHywdqXcWge0+O655sX9NV6rMQ6MZCi1V23i1hIgiPEdp
	 F0uWzXLOTK0VOJSot3+tJEkN2d1q8EL8YO4UXV3QWKYI86X8VQIjnNmcy27mSfGkRUdat
	 1hYP7+Qwn8qPKz4AF5umoIN+rCJawW1+PnSepsP6eVHiyfaICudP3OWv7d7P7DhrKpAsy
	 74pLt+rc1rnAyXJZt6AIakhVkqqoHR2HOfNx0ydo8FxmptrLsz/GK7Cg8ZSpspHrcGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsEAR6e5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CA5606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 21:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsEAR6e5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0061F000D9;
	Fri, 18 Dec 2026 21:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797629649;
	bh=tiZFsVaXJnZlxAv8E8/KB7qVdi0letBjdQ6a51puev4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jsEAR6e5jLQCdXxAcv08hPXMdWU4GryTjoBnNXfNUgsfqFMUhzKf7kqeo/7YjFOO9
	 Lf19DxE+W0+Ximc7mrpwC1TA55JCo9b7ZSXmhzYl8zPOdj7EK8DQaU+bkawUeCC980
	 M4Bb4iIKSuGJotDU5iti2Wgf4ksZPCNHvdJeL3oeiqaZ3kcOkC0icnaJcdvKwrYwXp
	 9hpyKA/N6umqHzZAdbYJjM12bvT3y4X383DZ5UDM2DzLQ7ndwVc+4DAoy8dRIa25lN
	 RL+qaKUC54AWAge8LNRlke1oxlbEkl7OBxYn3JGgIWhoo92rgfrJ3s2SRW9Qk3ZBzy
	 JTMKVRFGfpkyg==
Message-ID: <sashiko-outbox-278696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] HID: haptic: restore autonomous mode on init
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2VhbiBPJ0JyaWVu?= <seobrien@google.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218212411.2729790-3-seobrien@google.com>
References: <20261218212411.2729790-1-seobrien@google.com>
 <20261218212411.2729790-3-seobrien@google.com>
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
Date: Fri, 18 Dec 2026 21:34:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: haptic: unconditional switch_mode() clobbers Auto
  Trigger on failed GET
--

commit fd0363a91547aab3f9e1973a20567cf543e9dc66
Author: Sean O'Brien <seobrien@google.com>

HID: haptic: restore autonomous mode on init

This commit falls back to press_ordinal when default_auto_trigger is
HID_HAPTIC_ORDINAL_WAVEFORMSTOP and calls switch_mode() during
hid_haptic_init() to put the device into autonomous mode.

> diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> index 9497ecc8361af..4d2791a155aee 100644
> --- a/drivers/hid/hid-haptic.c
> +++ b/drivers/hid/hid-haptic.c
> @@ -456,6 +456,15 @@ int hid_haptic_init(struct hid_device *hdev,
>  	for (r =3D 0; r < haptic->auto_trigger_report->maxfield; r++)
>  		parse_auto_trigger_field(haptic, haptic->auto_trigger_report->field[r]=
);
> =20
> +	if (haptic->default_auto_trigger =3D=3D HID_HAPTIC_ORDINAL_WAVEFORMSTOP=
 &&
> +	    haptic->press_ordinal) {
> +		dev_warn(&hdev->dev,
> +			 "Auto trigger initialized to WAVEFORM_STOP, falling back to WAVEFORM=
_PRESS (%u)\n",
> +			 haptic->press_ordinal);
> +		haptic->default_auto_trigger =3D haptic->press_ordinal;
> +	}
> +	switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);

[Severity: Medium]
Can calling switch_mode() unconditionally here overwrite the hardware Auto
Trigger feature report with zeros if the initial HID_REQ_GET_REPORT failed =
or
was skipped?

hid_haptic_feature_mapping() queries auto_trigger_report via void
hid_hw_request(), so failures go unnoticed.  With HID_QUIRK_NOGET (set by
usbhid_parse() for boot-protocol mouse interfaces), __usbhid_submit_report()
silently drops HID_REQ_GET_REPORT while still sending HID_REQ_SET_REPORT.

When that read is skipped or fails, default_auto_trigger stays 0 (invalid,
since haptic ordinals start at 1) and all other auto_trigger_report fields
remain zeroed.  Previously hid_haptic_init() left firmware state untouched;
now switch_mode() sends that zeroed report, breaking click haptics on probe.

Moving switch_mode() inside the fallback branch, or guarding it on a non-ze=
ro
default_auto_trigger, would avoid clobbering unread feature reports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218212411.2729=
790-1-seobrien@google.com?part=3D2
