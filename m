Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198613;
	b=3Ip/R7+07k20xaOkoIzl4jeOS2Ks6QzFTPVH2942bOLi8B0/mKM3bASwSRb0i6vi4tmZ
	 CKjXFn+4jbSOx754eaFoyofjH4xGMzepyemfxLEfxXPhZ3W2MfH0OQcD746s9uEDwLJL5
	 0Dh1ASrpmoee1v0FJlq9855nkVbjK8qpKR11EbbSsr2NlDEc/+489oesgjx8H0Ak2qzcC
	 YCv2bwYhtOJBFa8kUnRoraQOY4j7PO/ky5ysoiN49S/pNPa1DuUWi5jwiDzoEEZ00o1mN
	 YDFKII4QJPgvI7yo0e0UVQTjOnxXUJ/anBVXQcVVNIm+63oYkRH4pwtS6OvHF916rGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F1oq2cZxsHnGF3B9lQb4G/zVVb1Pz2FjR4bMveGYogk=;
	b=KLEUyUbZtVk8sXKR+v7dhWIuIKXKDeTG6jftYt9P+IC2/TMeajyu/Chyji8kZ0D25/Yq
	 01kmpw9syLVnt2oMfr5b7Uz4p16DSKElO+OELISl9WqA1yrSe1AbnLhGLqRWIhDwp8IBN
	 gGh+BAWhXbZwxbhoU7lennZDW7OAov5OQVvK0/Sg5bpHT93vB5VrY+ZIxigpRIL3Uln22
	 a3Jb7FE4w2kUZscTy63v3nHtt/hCuFpNnIFBl7hCrl1gYa7Dy2D7v1+RQiGfy8MNxGsKM
	 tl6dMKGWTboagasFSzq5ku2aF0QsRtG7tC4kzGrXMSZItLNwv14N48Jy2ft4EfnNFBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWr+RR+c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EDB606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWr+RR+c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927AC1F00936;
	Sun, 13 Dec 2026 21:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198613;
	bh=F1oq2cZxsHnGF3B9lQb4G/zVVb1Pz2FjR4bMveGYogk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LWr+RR+cuPIIpytQ3ZGdoDrg1+Z/TZfqxO4WaqCxwcceMFtewB9S7/uc2Sqzpocny
	 b3kqoUbsHGvVGHTxSDjIpXF5b8fd1en+b7Pd9en7EBxbylCwXv6XsKMy3yXL/psIDT
	 bqLKOxmSQolvbPMBnL1DEFs2TBz1+OFUMaDU1QsGIJy2oYpiFBN0nH+BDdfrp+YuRE
	 TugsQVbCjgQTxKy418n/VWXdGFcjC8oyrfRmMhdwBneESbWAgl9NTX9rTpkeI8/i3r
	 5rDgpIAYDc0e/QaYVHMgsl22+GvsUesTDHKLXNHn8uSRD9ogrr0DA08IsosXWLqM4S
	 ja1OiI8EF6jXw==
Message-ID: <sashiko-outbox-267326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 15/20] HID: asus: identify XG Mobile stations and
 bind the LED to the reported model
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-16-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-16-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:50:11 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] HID: asus: asus_xgm_init() breaks LED sysfs ABI and risks name
  truncation
- [Medium] HID: asus: incomplete transfer and return validation in XG
  Mobile query
- [Medium] HID: asus: asus_xgm_init() stalls probe retrying permanent
  errors
- [Low] HID: asus: unsanitized info->model in asus_xgm_init() LED name
  and logs
- [Low] HID: asus: missing devm_kfree() on early return 0 in
  asus_xgm_init()
- [Low] HID: asus: asus_xgm_get_identity() retains stale info fields
  across retries
- [Low] HID: asus: unanchored strnstr() in asus_xgm_take_field()
  misparses tags
--

commit 0a8c59400ccd0be443c4c5afff00ecb36fdf3555
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: identify XG Mobile stations and bind the LED to the reported mod=
el

This commit queries XG Mobile stations over vendor feature report 0x5E at
probe time to parse their identity string, restricts LED registration to
GC31, GC32, and GC33 models, and includes the reported model in the LED
classdev name.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 9808cc3599d48..b9e8552770cd8 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5127,6 +5159,176 @@ static int asus_battery_probe(struct hid_device *=
hdev)
>  	return ret;
>  }
> =20
> +/**
> + * asus_xgm_query() - Run a query command against an XG Mobile station
> + * @hdev: HID device
> + * @subcmd: query sub-command
> + * @buf: buffer to store the answer in
> + * @buf_size: size of @buf
> + *
> + * Windows re-sends the "ASUS Tech.Inc." unlock before every command
> + * burst, so do the same.
> + *
> + * Return: 0 on success, negative errno on failure.
> + */
> +static int asus_xgm_query(struct hid_device *hdev, u8 subcmd,
> +			  u8 *buf, size_t buf_size)
> +{
> +	const u8 unlock[] =3D {
> +		FEATURE_KBD_LED_REPORT_ID2,
> +		'A', 'S', 'U', 'S', ' ', 'T', 'e', 'c', 'h', '.', 'I', 'n', 'c', '.'
> +	};
> +	const u8 cmd[] =3D { FEATURE_KBD_LED_REPORT_ID2, ASUS_XGM_CMD_QUERY, su=
bcmd };
> +	int ret;
> +
> +	ret =3D hid_hw_power(hdev, PM_HINT_FULLON);
> +	if (ret < 0)
> +		return ret;
> +
> +	scoped_guard(mutex, asus_cmd_lock(hdev)) {
> +		ret =3D asus_kbd_set_report_locked(hdev, unlock, sizeof(unlock));
> +		if (ret >=3D 0)
> +			ret =3D asus_kbd_set_report_locked(hdev, cmd, sizeof(cmd));
> +		if (ret >=3D 0)
> +			ret =3D asus_kbd_get_report_locked(hdev, FEATURE_KBD_LED_REPORT_ID2,
> +							buf, buf_size);
> +	}
> +
> +	hid_hw_power(hdev, PM_HINT_NORMAL);
> +
> +	return ret;
> +}

[Severity: Medium]
Can partial USB HID transfers be silently accepted as valid responses here?

Both asus_kbd_set_report_locked() calls only check ret >=3D 0, so a short
SET_REPORT proceeds to GET_REPORT instead of failing with -EIO as
asus_xgm_led_set() does.  asus_xgm_query() also returns the positive byte
count from asus_kbd_get_report_locked(), contradicting its 0 return doc.

In asus_xgm_get_identity(), that returned byte count is ignored in favor of
the descriptor length len, so a short GET_REPORT read truncated mid-model
can be accepted instead of retried.  buf[ASUS_XGM_RESP_REPORT_ID] is also
never checked against FEATURE_KBD_LED_REPORT_ID2.

[ ... ]

> +static void asus_xgm_info_assign(char *dst, size_t dst_len,
> +				 const char *src, size_t src_len)
> +{
> +	const char *sep =3D strnchr(src, src_len, ';');
> +	size_t n =3D sep ? (size_t)(sep - src) : src_len;
> +
> +	if (n >=3D dst_len)
> +		n =3D dst_len - 1;
> +
> +	memcpy(dst, src, n);
> +	dst[n] =3D '\0';
> +}

[Severity: Low]
Should device-supplied identity bytes be sanitized before storing them?

asus_xgm_info_assign() copies any non-NUL, non-semicolon bytes verbatim, and
asus_xgm_is_supported_model() only checks the 4-byte family prefix.  Control
characters, whitespace, or extra colons from a non-conforming device would
land in kernel logs and the /sys/class/leds/ name.

[ ... ]

> +static void asus_xgm_take_field(char *dst, size_t dst_len,
> +				const char *identity, size_t identity_len,
> +				const char *tag)
> +{
> +	size_t tag_len =3D strlen(tag);
> +	const char *found =3D strnstr(identity, tag, identity_len);
> +	size_t value_off;
> +
> +	if (!found)
> +		return;
> +
> +	value_off =3D (found - identity) + tag_len;
> +	if (value_off > identity_len)
> +		return;
> +
> +	asus_xgm_info_assign(dst, dst_len, identity + value_off,
> +			     identity_len - value_off);
> +}

[Severity: Low]
Can strnstr() match a tag substring inside an earlier field value or tag
name?

Because the match is not anchored to the start of identity or a preceding
';', a payload such as "MB:FOO_SN:BAR;SN:REAL;" extracts the wrong value and
could misidentify a station.  Checking that found =3D=3D identity or
found[-1] =3D=3D ';' (and continuing the search if not) avoids this.

[ ... ]

> +	asus_xgm_take_field(info->mainboard, sizeof(info->mainboard),
> +			    payload, payload_len, ASUS_XGM_TAG_MAINBOARD);
> +	asus_xgm_take_field(info->serial, sizeof(info->serial),
> +			    payload, payload_len, ASUS_XGM_TAG_SERIAL);
> +	asus_xgm_take_field(info->model, sizeof(info->model),
> +			    payload, payload_len, ASUS_XGM_TAG_MODEL);
> +	asus_xgm_take_field(info->part_number, sizeof(info->part_number),
> +			    payload, payload_len, ASUS_XGM_TAG_PART);
> +
> +	if (!info->model[0])
> +		return -ENODEV;
> +
> +	return 0;
> +}

[Severity: Low]
Does asus_xgm_get_identity() leave stale fields in info across retries?

asus_xgm_init() reuses the same info buffer across attempts, and
asus_xgm_take_field() leaves dst untouched when a tag is absent.  Optional
fields from a failed attempt that lacked PRO: will survive into a later
retry that omits them; zeroing *info at entry would prevent that.

[ ... ]

> @@ -5406,14 +5608,49 @@ static void asus_initialize_reports(struct hid_de=
vice *hdev)
> =20
>  static int asus_xgm_init(struct hid_device *hdev, struct asus_drvdata *d=
rvdata)
>  {
> +	struct asus_xgm_info *info;
>  	const char *name;
> -	int ret;
> +	int attempt, ret;
> +
> +	info =3D devm_kzalloc(&hdev->dev, sizeof(*info), GFP_KERNEL);
> +	if (!info)
> +		return -ENOMEM;
> +
> +	/*
> +	 * The station reports its identity through the query protocol: the
> +	 * reported model decides whether the LED interface is registered.
> +	 * The LED name is that model, then the bus identity. One missed
> +	 * transfer used to leave that LED unregistered, so try three times
> +	 * and wait a second between attempts.
> +	 */
> +	for (attempt =3D 0; attempt < 3; attempt++) {
> +		ret =3D asus_xgm_get_identity(hdev, info);
> +		if (!ret)
> +			break;
> +		if (attempt < 2)
> +			ssleep(1);
> +	}
> +	if (ret < 0) {
> +		hid_warn(hdev, "Failed to query XG Mobile identity: %d\n", ret);
> +		return 0;
> +	}

[Severity: Medium]
Should this retry loop bail out immediately on permanent errors instead of
sleeping in synchronous USB probe?

asus_probe() runs synchronously on hub_wq while holding USB hub and port
locks, and each attempt runs up to three USB control transfers plus
uninterruptible ssleep(1).  Retrying -EINVAL, -ENOMEM, or disconnect stalls
sibling ports on the same hub.

The ret < 0 check also turns -ENOMEM from asus_xgm_get_identity() into
return 0, inconsistent with the devm_kzalloc() checks in this function.

[ ... ]

> +	if (!asus_xgm_is_supported_model(info)) {
> +		hid_warn(hdev, "Unsupported XG Mobile model %s\n", info->model);
> +		return 0;
> +	}

[Severity: Low]
Do both early return 0 paths in asus_xgm_init() leave info allocated until
device removal?

Because asus_xgm_init() returns 0, asus_probe() succeeds and keeps hdev
bound, so the devm_kzalloc() buffer is pinned for the lifetime of the device
without being referenced.  Calling devm_kfree(&hdev->dev, info) on these
paths, or allocating after validation succeeds, would avoid retaining it.

[ ... ]

> -	name =3D devm_kasprintf(&hdev->dev, GFP_KERNEL, "asus:xgm-%s:led",
> +	name =3D devm_kasprintf(&hdev->dev, GFP_KERNEL, "asus:xgm-%s-%s:led",
> +			      info->model,
>  			      strlen(hdev->uniq) ? hdev->uniq : dev_name(&hdev->dev));

[Severity: High]
Does renaming the LED class device break the existing /sys/class/leds/ ABI
and risk truncating the name?

Commit e16927855d82 ("HID: asus: add support for xgm led") already exposes
this LED as asus:xgm-<uniq>:led.  Inserting info->model changes that
user-visible path and goes against Documentation/leds/leds-class.rst, which
deprecates embedding product names in LED device names.

Adding up to 31 bytes of model name also leaves only 49 bytes before
LED_MAX_NAME_SIZE (64), where led_classdev_next_name() silently truncates
the bus identifier and trailing :led suffix via strscpy().

Gating registration on the 0xCE 0x01 query and GC31/GC32/GC33 allowlist also
drops the LED interface for any station on these PIDs that does not answer
or reports another model.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D15
