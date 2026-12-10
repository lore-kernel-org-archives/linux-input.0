Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927173;
	b=NAzx9S+hASnLbty+Qn7XifluTnzd2sg89V5Qae88SYd06+lBF6JjVhYq5KLwU/NAd1HQ
	 IkXeLEXT7iKBDcPZqcwYV+8KeM1jH6eu4NGvW5Eu4wigvzRsNZ2GThNsbOQwqYCr9m+8H
	 QtmbyOxopZ7jRtCxlXtwJptlN3LBBgOt59GcAD6QVjkP0cfBygGD7qyIEg9XuAa0PKlxD
	 GdNqtSulZ9izLlMnJZ3228ndGVRyx1E4/tcoacqqndY7E6PsngVRNCOm0ZLvfp3B4l3xG
	 AWQDGNVF9AJ77jOQrDC5xnUOaB+21XY/VEtwICyfnYVKoa64jRBULFmY617tF31rjPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I6pqBPuHk+lOXbEWWzEJ0FhwV3a3W5MdyLrJg8uPkjk=;
	b=bfNo17sB6AASFhfIrKZNytT2/RI0cZ14OFHNmUUg7vRvIz6+G27eLV6Pb0q7ZxpRgUEG
	 eg7g6fVmc1CHM4jl/p+/ccoY5Bkd0ACGjvE2dHthFG0KOR5Cr3x9mclaAanVCfIXbihYQ
	 UrSTXkPQ9/TOXcLYwDWvOBDeJmgcI5GLXIDn/6BREpyqIbDpe7nLLZAfOthfdNcFe/i35
	 5Xfe7GXhHGhIiFZizRIj7nOQWJAz+7LZR0wAFuN8wPXuA53t0ijqCvJLQ5ehQLZHAo+ab
	 IBtbbQtKLoh0jIzG9CMrggqXI+dUWrvl4gJvTHQhV8fEosAyU9wFSeq5KlN9dGQNXpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1LjqIPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66E4606A31A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1LjqIPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569751F0092B;
	Thu, 10 Dec 2026 18:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927173;
	bh=I6pqBPuHk+lOXbEWWzEJ0FhwV3a3W5MdyLrJg8uPkjk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h1LjqIPB9BlTua6MkZaRDpE89Mt2YpLzdK6Loa88iAhYXz8zhVBRmCdsrjxpwomx1
	 1bvxFsXSpcZ/sGDmtdqD/N/BormD/LFCxJpwr40YPI+vePNv6kpZGjwR7RHVz4c8Ec
	 fJKPy/45nvRDg9ENsfUk8NlNJrt0Ck02Cr4XQcgZnS11S7t5MT7aSLFHmxneleeLUJ
	 8CP6OQTYNvgy+ZDNwmZmA6EPicrjUMVvSmH/DFkHIX/5C9C9+YhPOEAz1N2T16KMeQ
	 DF4tpFW69gBhUGuazizV5tLYsN9ctZh26QAZbyTqpEfLg/fpkMATgSl9ocXW+EZzoV
	 tYWugw4xuYrGA==
Message-ID: <sashiko-outbox-261844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 14/19] HID: asus: identify XG Mobile stations and
 bind the LED to the reported model
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-15-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-15-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:26:12 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] HID: asus: asus_xgm_init() breaks LED sysfs ABI and risks name
  truncation
- [Medium] HID: asus: asus_xgm_init() stalls probe retrying permanent
  errors
- [Low] HID: asus: unsanitized info->model in asus_xgm_init() LED name
  and logs
- [Low] HID: asus: unanchored strnstr() in asus_xgm_take_field()
  misparses tags
- [Low] HID: asus: asus_xgm_get_identity() retains stale info fields
  across retries
- [Low] HID: asus: missing devm_kfree() on early return 0 in
  asus_xgm_init()
--

commit e983fcbd225140c7126eccc33c2deebbaf9468a7
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: identify XG Mobile stations and bind the LED to the reported mod=
el

This patch queries the XG Mobile station identity over report 0x5e at
probe time, restricts LED registration to GC31/GC32/GC33 models, and
includes the reported model in the LED class device name.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 48dc33b0c0158..f88b166e788cd 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -4998,6 +5030,169 @@ static int asus_battery_probe(struct hid_device *=
hdev)
>  	return ret;
>  }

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
Should asus_xgm_info_assign() validate or sanitize the characters copied
from the HID feature report?

asus_xgm_is_supported_model() only checks the 4-byte family prefix, so any
non-NUL, non-semicolon bytes after it (such as colons, whitespace, or
control characters) are interpolated verbatim into the LED classdev name
and kernel logs.  kobject_set_name_vargs() only replaces '/', so extra
colons or control bytes would break the colon-delimited LED naming format
and userspace sysfs parsing.

[ ... ]

> +static void asus_xgm_take_field(char *dst, size_t dst_len,
> +				const char *identity, size_t identity_len,
> +				const char *tag)
> +{
> +	size_t tag_len =3D strlen(tag);
> +	const char *found =3D strnstr(identity, tag, identity_len);
> +	size_t value_off;

[Severity: Low]
Can strnstr() here match a tag inside another tag name or an earlier field
value?

Because the search is not anchored to the start of the payload or a ';'
delimiter, a tag like "PRO:" would match inside "XPRO:" or an earlier
field value, extracting the wrong substring and potentially misidentifying
or rejecting a supported station.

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
Can stale fields from a failed identity query persist in info across retry
attempts?

asus_xgm_init() passes the same info buffer on every retry, and
asus_xgm_take_field() leaves dst untouched when a tag is absent.  If an
earlier attempt fills an optional field like serial or mainboard before
failing the info->model[0] check, and a later attempt succeeds without
that tag, the stale value remains in drvdata->xgm_info.  Zeroing *info at
the start of asus_xgm_get_identity() would avoid this.

[ ... ]

> @@ -5268,14 +5463,49 @@ static void asus_initialize_reports(struct hid_de=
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
Should this retry loop stop immediately on permanent errors instead of
sleeping with ssleep(1) during synchronous USB probe?

asus_probe() runs synchronously during USB hub enumeration, so retrying
unconditionally on -EINVAL, -ENOMEM, or disconnect errors stalls sibling
port enumeration on the hub for at least two seconds (and up to nine
5-second USB control timeouts).

A few related issues make this easier to hit:

- asus_probe() gates asus_xgm_init() on FEATURE_KBD_REPORT_ID (0x5a)
  rather than FEATURE_KBD_LED_REPORT_ID2 (0x5e), so a missing or short
  0x5e report deterministically returns -EINVAL on every attempt.
- -ENOMEM from kzalloc() in asus_xgm_get_identity() is retried and then
  swallowed as return 0, unlike the devm_kzalloc() failures in this
  function.
- asus_xgm_get_identity() checks len <=3D ASUS_XGM_RESP_HDR_LEN only after
  allocating buf and running the USB transfers, and reuses -ENODEV for
  malformed responses, conflating protocol errors with device disconnect.

> +	hid_info(hdev, "XG Mobile: model %s, serial %s\n",
> +		 info->model, info->serial);
> +
> +	if (!asus_xgm_is_supported_model(info)) {
> +		hid_warn(hdev, "Unsupported XG Mobile model %s\n", info->model);
> +		return 0;
> +	}
> +
> +	drvdata->xgm_info =3D info;

[Severity: Low]
Does this leave the devm_kzalloc()'d info pinned until device unbind on
both early return 0 paths?

Because asus_xgm_init() returns 0 when the identity query fails or the
model is unsupported, asus_probe() succeeds and keeps hdev bound without
recording drvdata->xgm_info.  Calling devm_kfree(&hdev->dev, info) before
returning 0 (or allocating info only after model validation) would avoid
retaining unused memory for the lifetime of the device.

[ ... ]

> -	name =3D devm_kasprintf(&hdev->dev, GFP_KERNEL, "asus:xgm-%s:led",
> +	name =3D devm_kasprintf(&hdev->dev, GFP_KERNEL, "asus:xgm-%s-%s:led",
> +			      info->model,
>  			      strlen(hdev->uniq) ? hdev->uniq : dev_name(&hdev->dev));

[Severity: High]
Does renaming the LED from asus:xgm-<uniq>:led to
asus:xgm-<model>-<uniq>:led break the userspace /sys/class/leds/ ABI
introduced by commit e16927855d82 ("HID: asus: add support for xgm led")?

Userspace tools and udev rules expecting the existing path will break on
supported XG Mobile stations, and Documentation/leds/leds-class.rst
deprecates embedding product or model names in LED classdev names.

Inserting up to 31 bytes of info->model before hdev->uniq also risks
truncating the trailing ":led" suffix, because led_classdev_next_name()
copies the name with strscpy() into a LED_MAX_NAME_SIZE (64-byte) buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D14
