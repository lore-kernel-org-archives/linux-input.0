Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198571;
	b=AIRW4kvuBJmTYvBkxCQz/QAdpovEu1e7RqynmpY/TAOmJo6K20hmyMg60usclXzogOmr
	 Qt3HJFuMLCxe+BKOH+JC89kz+o5Jvc9FGSbXT94GX/8nT5s6f6clCzXRV5oyIIqohPE2y
	 we3YPjvB5BOv4DUTP097jRGufE5Zy6b0ffLrl/2JmoeE4eKpZRyUbWnsATN6D/7UfGg8Y
	 SSEyyCtQCrbAWvrGfUzDmawrntvlECxuPAIR8Tnnkrhfw1je8XnO0sZYrWJ+jI57h3bp0
	 YdBjTA5f36FW+VJs7VRkoyooGO22OgBO4pTgVBh5WKTO5nDEdhkRJbIYPIEVlZswV/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FcXpQIUDOmpNeh2h6kYoVQxtm3p78sbCpyohtUZJQcY=;
	b=e3r7tAU3Xx3Fr/Fzak8aVyHMnsrU8rPb3Sc2g0X7lAgZDGax/3ItNhx32qsbwzcSUrQr
	 8RU0cTkPRhfEKBMja6uWU57wYMJxXH68rClatK7A/lf+5ePYwrzVu7I8Sv409/BNqU6DV
	 J+SUEXg58RDZuOkSwtx4hi0tT0vkWsMCypmG08VKejy0VopKxyzv/WQ67eZEW93UDSr0j
	 YfKGj/dYdEx25Ef7T3QR6XR0TNSaHfyxcEacFrokvzXB653+SZPjZJYqiFvLsVUEZl69T
	 mQPAkoYx7HVabP9Dx4HetD7lQhoY8ZVCzkkmdT9OHm0DwnI+deZ7x8I0yt7xdYQDJlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWiwvow+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ADB606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWiwvow+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9B321F00936;
	Sun, 13 Dec 2026 21:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198570;
	bh=FcXpQIUDOmpNeh2h6kYoVQxtm3p78sbCpyohtUZJQcY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EWiwvow+NDrPINJW0IRdrwKid09Q0zoq9keg5MmKvHed/js+cdhNAgCfzMd3KKp5y
	 bqh2Aebgfbrmi8jeQiuQ2cXQJ0SLyHQLzzpA6UHuqP5niQqVHEvVuE2pNVuuPu2hPt
	 os74NyTtU+to4uVqoCidAthgnhLszx+uA+lPE9AvGKKvxo87nesglvjD6Y4yv9IUzQ
	 6Rq6n8hVdDtiouCWWkuu/1y8lkCEn/IJs11cDgsbgqVaclnQSgRi/emCWANe7xTdHD
	 NvQp5vtBe4fNhMp3NeKcw4iqjOCyhJQni9dL3sFvM/j08djqzobEkYnUgCV1B6ncNN
	 NXD4TqCN0uJww==
Message-ID: <sashiko-outbox-267325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 16/20] HID: asus: expose XG Mobile identity and
 firmware information
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-17-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-17-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:49:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] HID: asus: unbalanced sysfs_remove_group() on asus_xgm_init()
  create error
- [Low] HID: asus: asus_xgm_get_version() ignores short-read length from
  asus_xgm_query()
- [Low] HID: asus: asus_xgm_tlv_str() scans binary prefix and aborts on
  first false match
--

commit f8261ec48476dd5c925ae02788af66bf92f9f9f2
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: expose XG Mobile identity and firmware information

This commit queries the XG Mobile firmware version and generation at probe
time and exposes the station identity and version fields as read-only sysfs
attributes on the HID device.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index b9e8552770cd8..5c1e68e399b35 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5329,6 +5338,153 @@ static bool asus_xgm_is_supported_model(const str=
uct asus_xgm_info *info)
>  	return false;
>  }
> =20
> +/**
> + * asus_xgm_tlv_str() - Extract a "tag, length, data" field
> + * @dst: destination buffer
> + * @dst_len: size of @dst, including the trailing NUL
> + * @buf: answer of a version query
> + * @len: size of @buf
> + * @tag: three-character tag to look for
> + *
> + * Return: 0 on success, -ENOENT if @tag is missing or its data does not
> + * fit in @dst.
> + */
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
> +	 * at every byte rather than walked as a packed list.
> +	 */
> +	while (p + ASUS_XGM_TLV_HDR_LEN <=3D end) {
> +		if (!memcmp(p, tag, ASUS_XGM_TLV_TAG_LEN)) {
> +			n =3D p[ASUS_XGM_TLV_TAG_LEN];
> +
> +			if (n >=3D dst_len ||
> +			    end - (p + ASUS_XGM_TLV_HDR_LEN) < n)
> +				return -ENOENT;
> +
> +			memcpy(dst, p + ASUS_XGM_TLV_HDR_LEN, n);
> +			dst[n] =3D '\0';
> +			return 0;
> +		}
> +
> +		p++;
> +	}
> +
> +	return -ENOENT;
> +}

[Severity: Low]
Can asus_xgm_tlv_str() miss the real TLV entry if the 8-byte binary prefix
or an earlier field happens to contain the 3-byte tag?

The scan starts at buf + ASUS_XGM_RESP_PAYLOAD inside the 8-byte binary
prefix, and when a 3-byte match fails the length check it returns -ENOENT
immediately instead of advancing p and continuing.  Starting past the
8-byte prefix and continuing on an invalid length avoids false misses.

Also, when fewer than ASUS_XGM_TLV_HDR_LEN bytes remain, the loop condition
p + ASUS_XGM_TLV_HDR_LEN <=3D end forms a pointer past end; checking
end - p >=3D ASUS_XGM_TLV_HDR_LEN avoids out-of-bounds pointer arithmetic.

[ ... ]

> +static int asus_xgm_get_version(struct hid_device *hdev,
> +				struct asus_xgm_info *info)
> +{
> +	size_t len =3D asus_report_len(hdev, FEATURE_KBD_LED_REPORT_ID2);
> +	int ret;
> +
> +	if (!len)
> +		return -EINVAL;
> +
> +	u8 *buf __free(kfree) =3D kzalloc(len, GFP_KERNEL);
> +	if (!buf)
> +		return -ENOMEM;
> +
> +	ret =3D asus_xgm_query(hdev, ASUS_XGM_QUERY_VERSION, buf, len);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (len <=3D ASUS_XGM_RESP_HDR_LEN ||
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
Should asus_xgm_get_version() validate the header and TLV bounds against
the byte count returned by asus_xgm_query() instead of len?

asus_kbd_get_report_locked() returns the actual transfer length from
hid_hw_raw_request() while zero-padding the rest of buf.  On a short read,
checking len lets a truncated response pass the header and TLV length
checks and exposes zero-padded strings in dmesg and sysfs instead of
rejecting them.  Using min_t(size_t, ret, len) bounds parsing to the bytes
actually received.

[ ... ]

> @@ -5645,9 +5801,29 @@ static int asus_xgm_init(struct hid_device *hdev, =
struct asus_drvdata *drvdata)
> =20
>  	drvdata->xgm_info =3D info;
> =20
> +	ret =3D asus_xgm_get_version(hdev, info);
> +	if (ret < 0)
> +		hid_warn(hdev, "Failed to query XG Mobile version: %d\n", ret);
> +	else
> +		hid_info(hdev, "XG Mobile: firmware %s, generation %s\n",
> +			 info->firmware_version, info->generation);
> +
> +	/*
> +	 * The attribute group is not devm-managed: a creation failure is
> +	 * fatal and unwound through asus_xgm_init_err, while on the unbind
> +	 * path the removal is gated on xgm_info exactly like the creation.
> +	 */
> +	ret =3D sysfs_create_group(&hdev->dev.kobj, &asus_xgm_attr_group);
> +	if (ret) {
> +		hid_err(hdev, "Failed to create XG Mobile attributes: %d\n", ret);
> +		goto asus_xgm_init_err;
> +	}

[ ... ]

> @@ -5680,6 +5856,8 @@ static int asus_xgm_init(struct hid_device *hdev, s=
truct asus_drvdata *drvdata)
> =20
>  	return 0;
>  asus_xgm_init_err:
> +	sysfs_remove_group(&hdev->dev.kobj, &asus_xgm_attr_group);
> +	drvdata->xgm_info =3D NULL;
>  	drvdata->xgm_led =3D NULL;
>  	return ret;
>  }

[Severity: Low]
Does the sysfs_create_group() error path call sysfs_remove_group() on a
group that was never created?

sysfs_create_group() already cleans up any partially created files on
error, and sysfs_remove_group() expects the group to have been created
first.  Jumping past sysfs_remove_group() (or clearing drvdata->xgm_info
and returning directly) avoids the unbalanced removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D16
