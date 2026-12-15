Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304073;
	b=rbd1hdoxLj2a4SOTkFALt8Gl3U0OvZmSzDkXE2X9ePa8U3xH7hyQ29DDSmAz0iXam2UN
	 x8v69uelSt60TWsEPPVmudxNV2Na4WuRZIp6oFvUC9omqxMq5AmYNKHYg3GWhzQzHEKXj
	 9uRmPElCjj8KZ20bBG4xdvjdjFVBI1h3S2CxvYEE6P2QA5zifVR+4MCNNDc9x601nEWc8
	 HLIeqTCwVhPrJlRytSp92jn3VpiQ5eeVy1/RP9v6Vy28kgfLTFf+XonsPbAm6h8FDzyFv
	 PMMAuVUVd12fPfcyfIpgCjzJ6eSOaN6lH8lBfF7Y+RHRsHoCNizslLCtzjmTJ7gYDyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qan79U0v8uH9JC6sMokRgDpo8FAWXGsm+B6s0IIX1wk=;
	b=VMnCWf/bOAWl6OdqLLCBx4IJM0tmjG4OYR1CbnsuzxCQunSPOM92LTeaJ/fkNjyzsT1X
	 957euCfbMEBYe4OGEqT+focAffrBMTVq8a+jA9sV+qywEfsq4m+SeyfG5cKdDBD7UjvX3
	 pFEEKhvIV5lBv/2zpoJ0FE0yQwD5lYcBhqALhN5TYimcdj1pSKf3yC7sUba0bhYy5zFce
	 2Tow9NU0QPVZgPZAKsLzFKEoX0E8anI4B+W+RTGzaOTGg3tlwwZ94VO6YqWmhMeSiOnfj
	 XBjPmumVRUuqLjG7AP/x0o7ddPrjigdMh5GUkv015wL7EWCnmZFlR/AUpakCgIrzsvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSTYAFpt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432DA606A324
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSTYAFpt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 050041F01564;
	Tue, 15 Dec 2026 03:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304073;
	bh=Qan79U0v8uH9JC6sMokRgDpo8FAWXGsm+B6s0IIX1wk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lSTYAFptrb0WG+UdPsALte+eDdO8hR6RFgBcyNzf189X9S+Ne6w2jwkj2AgWBd1We
	 CkPfNTJEzvYqAwMExq6wuzLmaykL+jb55v9klAmI8JtLuH5R4kTAhqkXXQIP3KZmgq
	 V//Ag/OvQXt0wcw5eH/GihKYx6qJC7tV07QqyOpPRBKcDFQTAGTRex4bIdXaXpcN0A
	 vx08/NX5arEjLcOjoT9/7FFwrJTjmqEwA9tAj6Dc+OrloI49vgakTKQeBhCtCh2yd8
	 LYOSvLQNC6Sgk9fmNXK7vvgrjhlWBcwyR4KA6r9ZvwjPt/mNWhoEjSkDK1JxuTQJxS
	 mRnO6GRK7EOFg==
Message-ID: <sashiko-outbox-269900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 16/20] HID: asus: expose XG Mobile identity and
 firmware information
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-17-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-17-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:07:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] HID: asus: asus_xgm_get_version() ignores asus_xgm_tlv_str()
  errors
- [Low] HID: asus: asus_xgm_tlv_str() copies raw HID bytes without
  isprint()
- [Low] HID: asus: asus_xgm_tlv_str() scans binary prefix and accepts
  empty TLV
--

commit ec4c6cf8a43989784e1cce3f290dd59285e47d56
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: expose XG Mobile identity and firmware information

This commit queries the XG Mobile 0xCE 0x03 version command at probe time
and exposes the station identity and firmware fields as read-only sysfs
attributes on the HID device.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 2e0ba2de50995..ac2bb99822c8b 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5460,6 +5469,157 @@ static bool asus_xgm_is_supported_model(const str=
uct asus_xgm_info *info)

[ ... ]

> +static int asus_xgm_tlv_str(char *dst, size_t dst_len, const u8 *buf,
> +			    size_t len, const char *tag)
> +{
> +	const u8 *p =3D buf + ASUS_XGM_RESP_PAYLOAD;
> +	const u8 *end =3D buf + len;
> +	u8 n;
> +
> +	/*
> +	 * The payload starts with a binary prefix and then the fields.
> +	 * The station pads between fields with 0xff, so the tag is sought
> +	 * at every byte rather than walked as a packed list. A match whose
> +	 * length is invalid (e.g. inside the binary prefix) is skipped, not
> +	 * treated as the field being absent.
> +	 */
> +	while (end - p >=3D ASUS_XGM_TLV_HDR_LEN) {
> +		if (!memcmp(p, tag, ASUS_XGM_TLV_TAG_LEN)) {
> +			n =3D p[ASUS_XGM_TLV_TAG_LEN];
> +
> +			if (n < dst_len && end - (p + ASUS_XGM_TLV_HDR_LEN) >=3D n) {

[Severity: Low]
Should asus_xgm_tlv_str() skip the 8-byte binary prefix and reject an
empty length byte (n =3D=3D 0)?

If a 3-byte GEN or VER sequence appears by chance in that binary prefix
followed by a byte smaller than dst_len (including 0x00), the loop accepts
it as a valid field and returns early with an empty string or binary
prefix bytes instead of reaching the real TLV entry.

> +				memcpy(dst, p + ASUS_XGM_TLV_HDR_LEN, n);
> +				dst[n] =3D '\0';
> +				return 0;
> +			}
> +		}
> +
> +		p++;
> +	}
> +
> +	return -ENOENT;
> +}

[Severity: Low]
Can non-printable or control characters from the HID response end up in
dmesg and sysfs here?

Unlike asus_xgm_info_assign(), which replaces non-printable bytes with '?'
using isprint(), memcpy() copies raw device bytes verbatim into
info->generation and info->firmware_version.  Those fields are then
printed via hid_info() and exposed through xgm_generation and
xgm_firmware_version.

[ ... ]

> +static int asus_xgm_get_version(struct hid_device *hdev,
> +				struct asus_xgm_info *info)
> +{

[ ... ]

> +	if (len <=3D ASUS_XGM_RESP_HDR_LEN ||
> +	    buf[ASUS_XGM_RESP_REPORT_ID] !=3D FEATURE_KBD_LED_REPORT_ID2 ||
> +	    buf[ASUS_XGM_RESP_OPCODE] !=3D ASUS_XGM_CMD_QUERY ||
> +	    buf[ASUS_XGM_RESP_SUBCMD] !=3D ASUS_XGM_QUERY_VERSION)
> +		return -ENODEV;
> +
> +	asus_xgm_tlv_str(info->generation, sizeof(info->generation),
> +			 buf, len, ASUS_XGM_TAG_GENERATION);
> +	asus_xgm_tlv_str(info->firmware_version, sizeof(info->firmware_version),
> +			 buf, len, ASUS_XGM_TAG_FIRMWARE);
> +
> +	return 0;
> +}

[Severity: Low]
Why does asus_xgm_get_version() discard the return values of both
asus_xgm_tlv_str() calls and return 0 unconditionally?

When a response is truncated or neither GEN nor VER fits in info,
asus_xgm_get_version() still reports success, so asus_xgm_init() skips its
hid_warn() path and logs blank firmware and generation strings via
hid_info().  The length check also only requires more than
ASUS_XGM_RESP_HDR_LEN bytes rather than the 8-byte binary prefix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D16
