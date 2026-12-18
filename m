Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604137;
	b=zwZMRzknDmZjewi67VtAbE74NAWW5HElCRUXuLYdQq7/RkzqCxMVUGhEU17n5c2/J6kW
	 dWfyJLryPOzgzxRnaMuyV1KBQbGF2p8WrbY3qm19LsrZ5TyzsMTK0TDx3hcu0GA+3TPHh
	 4A5kfjUbhEp0dxkdW/sfoGM08NkrINmAXgQTCgQcFRgBvO4knOnIL1it0tw39+gY9shp5
	 cIDS/aBIu85rq8U6fu4emA77gbjqPYF/2mYpjzL3JG9eqW5N/GwUpBsDmoaxE+kg47//3
	 nbPsblHDSNgOgHImQWp7kKueTrE4tiTuZw9DlHCGd096z38bqYq0sWiTdm3Y4pQaz0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XfQIGB8tDhkQnyeMWeq6KcBz9Q3lfSUrvB/Mo+nU/Uw=;
	b=Rij/lLgpMirAhSbIbLkWKwuD79kGXMQF342vnMEqDey5vkhmJJig10tvf7nWFDswmjVC
	 WKiw0ZhzlQV2Wrjl7E17TpR4jatbi2lRqLgmrHClzpbbRhZ7SUUErRebBINGOm8Qoi2PX
	 wy5mvvEBk57DDBjQw9FHsaVofNl/M7H1up/oCSvRenwYjUS6Rdd1biI3CKfrgG9XEW8I3
	 JTZfyxY/XqaQj2/DrAg6I/BUdcOiXIVell4lxewTkf+of0l7fdY28YtFD9V0onupqWsq0
	 sHDAm0IcseCmfp42au0EtX2PtkikEZUok0qlOHxsv3d+8ijY0Szyqn1AZF77Y1Dku6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1PeIxFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CAA606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1PeIxFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 220981F000DB;
	Fri, 18 Dec 2026 14:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604137;
	bh=XfQIGB8tDhkQnyeMWeq6KcBz9Q3lfSUrvB/Mo+nU/Uw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n1PeIxFrQ9m59/K7rNk8wxKnfdqLSq47xDJO0oSvTgM7JNLTlmb3sJN7JAsmc0Pvl
	 7lB4QJO987ak+bsMsNvEuDFdxGpgpz027dkv53X3yXVSK0q+5KOkXx4frHLOFERcyO
	 EdPdPS5TMyN5XVm5JxYVzT9uWuw12T69OxNecSUxexsBng01jGE8n0Yj2d/wkRMJ8h
	 HJouiAbeX4p85F37QXeyabvAsGlJy6/hOPxpNJvAvleEQ75gbmtHrx2WYry76BPF4U
	 K09c0+WwcfMNGc1m3pEt76AAUux1DSV2L75KfifrW2CMQloq8c9d2bVre7QIcWKYGj
	 waZBGJCLFQuXQ==
Message-ID: <sashiko-outbox-277928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 01/20] HID: asus: size feature reports from the HID
 report descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-2-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-2-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:28:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: asus: report type mismatch between asus_has_report_id()
  and asus_report_len()
--

commit 8d5e90d206164ffdfe2faf649e1d96e43144fe8f
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: size feature reports from the HID report descriptor

This commit introduces asus_report_len() and asus_kbd_get_report() so that
feature report transfers are sized from the device's HID report descriptor
instead of hardcoded lengths, and removes the fixed report size constants.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index e41874df54003..c5faffbccf0be 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> +static size_t asus_report_len(struct hid_device *hdev, u8 report_id)
> +{
> +	struct hid_report *report;
> +
> +	report =3D asus_find_report(hdev, HID_FEATURE_REPORT, report_id);
> +
> +	return report ? hid_report_len(report) : 0;
> +}
> +
>  static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, s=
ize_t buf_size)
>  {
> +	size_t hw_len;
>  	int ret;
> -	struct hid_report *report;
> +
> +	if (!buf || !buf_size)
> +		return -EINVAL;
> +
> +	hw_len =3D asus_report_len(hdev, buf[0]);
> +
> +	/* The payload (including the report ID) must fit the device report. */
> +	if (!hw_len || buf_size > hw_len)
> +		return -EINVAL;

[ ... ]

> @@ -1034,17 +1142,12 @@ static void validate_mcu_fw_version(struct hid_de=
vice *hdev, int idProduct)
> =20
>  static bool asus_has_report_id(struct hid_device *hdev, u16 report_id)
>  {
> -	struct hid_report *report;
> -	int t;
> +	if (report_id >=3D HID_MAX_IDS)
> +		return false;
> =20
> -	for (t =3D HID_INPUT_REPORT; t <=3D HID_FEATURE_REPORT; t++) {
> -		list_for_each_entry(report, &hdev->report_enum[t].report_list, list) {
> -			if (report->id =3D=3D report_id)
> -				return true;
> -		}
> -	}
> -
> -	return false;
> +	return asus_find_report(hdev, HID_INPUT_REPORT, report_id) ||
> +	       asus_find_report(hdev, HID_OUTPUT_REPORT, report_id) ||
> +	       asus_find_report(hdev, HID_FEATURE_REPORT, report_id);
>  }

[Severity: Medium]
Can this mismatch between asus_has_report_id() and asus_report_len() break
devices that declare report 0x5a only as an Input report?

asus_has_report_id() matches Input, Output, and Feature reports, whereas
asus_report_len() checks only HID_FEATURE_REPORT and returns 0 otherwise.
The report helpers and their callers now reject a zero hw_len with -EINVAL,
dropping the previous fallback for undeclared feature reports.

On the ASUS T90CHI keyboard dock, where report 0x5a is declared only as an
Input item, asus_initialize_reports() calls asus_kbd_init() and logs
spurious -EINVAL warnings on every probe and reset_resume, and
asus_kbd_register_leds() fails backlight registration.

Later in this series, commit "HID: asus: add support for ROG Ally
handhelds" adds a !hw_len fallback to the locked report helpers for the
T90CHI dock, but asus_kbd_init(), asus_kbd_get_functions(), and
mcu_request_version() still return -EINVAL before reaching them.

Also, asus_kbd_init() computes min_t(size_t, sizeof(buf), hw_len) as if
reports shorter than 16 bytes were still handled, even though
asus_kbd_set_report() already rejects buf_size > hw_len with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D1
