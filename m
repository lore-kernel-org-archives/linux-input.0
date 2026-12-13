Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198384;
	b=m9whOm2MhIcrxRdh9hwv8RqtMA9ToTcJhK7kcTdpJfhbJ/yuM9TeafbYJjLJ+9Ipwas5
	 lvRKgCM1IiOmMiEvvcO52/J0B0wk5yxQQhwHe8Fu3+3z3uDn1RXVllYbAzkHj5kOwZaFO
	 0VVhzEqZxlijHhakHWMEt6N+CRdx3obixM2swnnQUDe8Z5LZgZyvnr44w8bsDGOdTHn+g
	 ucqFLDLZOTSXuBtjZROuskHL3O+TrDOQeO79qzKZW1N5oGoAAuh5F+omXEwtVw3I+nqJT
	 HuWJ9i3bkFCaH+Ur/KaHd6qx4SO4SL2rzUMCqniKm+w7ZKaZm2giJabEH7/EYPgT8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wIko4hg4/LAvsJ1tSD6n/KPTP8YI9eAPJz43SW6N9Gs=;
	b=GCT9tEdlwjgQ+4sShfXOuF9KtlVgq+lLXB+M1inYKwrUQzdoiiFtDPbLjRrUwBUvKuwy
	 Y48OKlGo0m+0396zo2VUqCXL2jK3+ruXPfsz1DFzdCd23R2brCOroV0iSOqNflOstxjh8
	 n0mt/TpHSZIwwRqsEfi4EspbOZlHv5sWPVDBDm+uvqczxmo2OZSs/PC66yJraO3a0Q1CY
	 +ipSZh3Y/DH5lGE0LnkfW4GuqzVOwElW9ZPe9UsK5de/lkAhJKEHE0g6P9kGl/paH7YPq
	 fF6Al5Gjky5vjKXzwQUDYvCt0K6nY8NSDityqtuKxLf0qcZrrIUj3uOGju+9+//B7yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsAF54JK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F82606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsAF54JK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25A71F00936;
	Sun, 13 Dec 2026 21:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198384;
	bh=wIko4hg4/LAvsJ1tSD6n/KPTP8YI9eAPJz43SW6N9Gs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CsAF54JKKlxmlOmD091Infm/ImGlZh7I4zWlibXy3ELJQHqSmCwvipQNMFyVRWm9y
	 xxYK85yOKjhjWhBGBVyVV4pavQk46YNQNgIKvaADfh0+MmT2EZNvjrJ2+NKPq5UufZ
	 kkwUE2APidJk4e9K/ci+AbuDtDIxdoh1EWrxuI+6lgT0N25GMSAY+ye3DISRRxPOB7
	 ZoiH2v7pUx7V+5hX9RVViXPIQQCfrTcu1KZ4gwFYh389CxFlX7qySLj/MUl9tY7IjB
	 cnVNDy2gpfjpSBZrGJeIHhSlryOoqGLOIFewWCWp9JXipzWirBMit5GD0pD+FsgSk1
	 +Rw+BRqFQ1XFQ==
Message-ID: <sashiko-outbox-267320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 02/20] HID: asus: size feature reports from the HID
 report descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-3-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-3-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:46:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: asus: report type mismatch in asus_has_report_id() and
  asus_report_len()
- [Low] HID: asus: redundant kzalloc() in asus_kbd_init() and
  asus_kbd_get_functions()
--

commit deb5c3d066683326cbc3c95548ac3530709d471e
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: size feature reports from the HID report descriptor

This commit derives feature report transfer lengths from the HID report
descriptor via asus_report_len(), zero-pads short writes in
asus_kbd_set_report(), and adds asus_kbd_get_report() for descriptor-sized
reads.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index e41874df54003..3d425d619cb66 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -629,41 +628,124 @@ static int asus_raw_event(struct hid_device *hdev,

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
> =20
>  	/*
> -	 * Do not send more than the declared size of the report, report ID
> +	 * Send a number of bytes exactly the declared size of the report, repo=
rt ID
>  	 * included. Sizes differ between devices: most ROG keyboards declare
>  	 * 64 bytes and the XG Mobile 300, while the Zenbook Duo keyboards, like
>  	 * the touchpads, declare 16 for report 0x5a, the size of the handshake,
>  	 * and do not answer the 64 byte writes sized for the ROG keyboards.
>  	 */
> -	report =3D hdev->report_enum[HID_FEATURE_REPORT].report_id_hash[buf[0]];
> -	if (report)
> -		buf_size =3D min_t(size_t, buf_size, hid_report_len(report));

[Severity: Medium]
Does rejecting missing feature reports here conflict with
asus_has_report_id(), which still matches HID_INPUT_REPORT and
HID_OUTPUT_REPORT?

All callers of asus_has_report_id() gate feature-report paths. On devices
such as the T90CHI keyboard dock, which declares report 0x5a only as an
Input report (see abfb9b9b80ae ("HID: asus: Fix up Zenbook Duo report
descriptors")), asus_has_report_id() returns true while asus_report_len()
returns 0.

Previously, b41665c64ab0 ("HID: asus: Do not send feature reports larger
than declared") fell back to sending buf_size bytes when no
HID_FEATURE_REPORT was declared. Now asus_initialize_reports() fails with
-EINVAL and logs warnings on every probe and reset_resume, and any device
whose firmware accepts feature transfers without declaring a
HID_FEATURE_REPORT item regresses.

On XG Mobile interfaces that declare 0x5a without a 0x5e feature report,
this also causes asus_probe() to abort via err_stop_hw when
asus_xgm_init() fails, though a later patch in the series changes
asus_xgm_init() to warn and return 0 instead. Should asus_has_report_id()
check only HID_FEATURE_REPORT, or should asus_kbd_set_report() keep the
fallback?

[ ... ]

> @@ -681,19 +768,20 @@ static int asus_kbd_init(struct hid_device *hdev, u=
8 report_id)
>  		return ret;
>  	}
> =20
> -	u8 *readbuf __free(kfree) =3D kzalloc(FEATURE_KBD_REPORT_SIZE, GFP_KERN=
EL);
> +	u8 *readbuf __free(kfree) =3D kzalloc(hw_len, GFP_KERNEL);
>  	if (!readbuf)
>  		return -ENOMEM;
> =20
> -	ret =3D hid_hw_raw_request(hdev, report_id, readbuf,
> -				 FEATURE_KBD_REPORT_SIZE, HID_FEATURE_REPORT,
> -				 HID_REQ_GET_REPORT);
> +	ret =3D asus_kbd_get_report(hdev, report_id, readbuf, hw_len);
>  	if (ret < 0) {
>  		hid_warn(hdev, "Asus handshake %02x failed to receive ack: %d\n",
>  			 report_id, ret);
> -	} else if (memcmp(readbuf, buf, sizeof(buf)) !=3D 0) {
> -		hid_warn(hdev, "Asus handshake %02x returned invalid response: %*ph\n",
> -			 report_id, FEATURE_KBD_REPORT_SIZE, readbuf);
> +	} else {
> +		cmp_len =3D min_t(size_t, sizeof(buf), hw_len);
> +		if (memcmp(readbuf, buf, cmp_len) !=3D 0) {
> +			hid_warn(hdev, "Asus handshake %02x returned invalid response: %*ph\n=
",
> +				 report_id, (int)cmp_len, readbuf);
> +		}
>  	}
> =20
>  	/*
> @@ -708,31 +796,34 @@ static int asus_kbd_get_functions(struct hid_device=
 *hdev,
>  				  u8 report_id)
>  {
>  	const u8 buf[] =3D { report_id, 0x05, 0x20, 0x31, 0x00, 0x08 };
> -	u8 *readbuf;
> +	size_t hw_len =3D asus_report_len(hdev, report_id);
>  	int ret;
> =20
> +	/*
> +	 * Function flags are at byte 6. A shorter report does not
> +	 * contain that byte.
> +	 */
> +	if (hw_len < 7)
> +		return -EINVAL;
> +
>  	ret =3D asus_kbd_set_report(hdev, buf, sizeof(buf));
>  	if (ret < 0) {
>  		hid_err(hdev, "Asus failed to send configuration command: %d\n", ret);
>  		return ret;
>  	}
> =20
> -	readbuf =3D kzalloc(FEATURE_KBD_REPORT_SIZE, GFP_KERNEL);
> +	u8 *readbuf __free(kfree) =3D kzalloc(hw_len, GFP_KERNEL);
>  	if (!readbuf)
>  		return -ENOMEM;
> =20
> -	ret =3D hid_hw_raw_request(hdev, report_id, readbuf,
> -				 FEATURE_KBD_REPORT_SIZE, HID_FEATURE_REPORT,
> -				 HID_REQ_GET_REPORT);
> +	ret =3D asus_kbd_get_report(hdev, report_id, readbuf, hw_len);
>  	if (ret < 0) {
>  		hid_err(hdev, "Asus failed to request functions: %d\n", ret);
> -		kfree(readbuf);
>  		return ret;
>  	}
> =20
>  	*kbd_func =3D readbuf[6];

[Severity: Low]
Do asus_kbd_init() and asus_kbd_get_functions() still need to heap-allocate
readbuf?

asus_kbd_get_report() already allocates a DMA-safe hw_len-byte bounce
buffer and copies min(buf_size, hw_len) bytes into the caller's buffer.
Using small stack buffers (u8 readbuf[sizeof(buf)] in asus_kbd_init() and
u8 readbuf[7] in asus_kbd_get_functions()) would avoid the second kzalloc()
and its -ENOMEM path.

Also, in asus_kbd_init(), cmp_len =3D min_t(size_t, sizeof(buf), hw_len) is
redundant because asus_kbd_set_report() already rejects calls where
sizeof(buf) > hw_len.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D2
