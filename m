Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198867;
	b=FRJR3pi44pafx6novf6X83LsXsjYP6Xc+4ntSqxGeikj19jxUgQs6hbMkRgpHs+c1Ozq
	 aqiKsJUysGoh+Nuz+ctzKiZrSSO1LRcdZXqmTbZ6vqEnkBA4OQWCE6vbE1PzkmWXUMCfx
	 mCAR0Og/pkgXjmc4lO+sUJi/+ki7Iz1h5M2RmDkLpuquY5IIE9ClgfBf9oggrOASaibtv
	 F/9waMfV1MdHmOX8HBsle2HCva5rPt++/USpHycH6fOyJxzDdbHOsEzW0OE7xURRtyKmw
	 1eKmVWjAYFtjho0egR6W+6OpiundLfKXwe9AU7PstXgN4k9Z2NuZHLZbV1Dr2yPL/fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k96L+3UmbI9e9xiF9Ktbsng3dGvXIcKsWOfPbYh+8fg=;
	b=rFg6Epxyn5j5TzRkUYbbTfzPl9/efYTQM8BtDot3Sl8dmuGosILXTRdJK3f4HlEmNJYo
	 KcH8QX9X30uLUgARNsAloAJIS8XqH8fvKTAqoNFmrkP/o3xSsAA9CvxPCRrzZlaj+FTt+
	 NqqaapKw3AQ9zC6sH+L1nKBiqTmg9sDyTu+56Ky8bfow036XBwCmp4G1xm8tfGeScS2t/
	 6RJDN2VwmHQQjn8j+MNhWP9hjUR/w8KfgvVhcJWRecq1L1kwXV17FWXWT/4XLFc+XZ0AY
	 lUhoafvKocdCGIoh+4//c0nqHo+PDVFZ/pK+etcRxGzK0AmS8hm+GSc28RObd1hHkJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTcsqmxF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35302606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTcsqmxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C9B1F00936;
	Sun, 13 Dec 2026 21:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198866;
	bh=k96L+3UmbI9e9xiF9Ktbsng3dGvXIcKsWOfPbYh+8fg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kTcsqmxFMwbF2zRixreELKrmhIG2XErAHc6o0PPmdzog5MUHTojyGVbNfiiNCgu7H
	 7fcHs3j+MHdjWRWfJvJ2LsV/6lSoP92Li6uEfZl/WhV80b80mZA10Sa2Qc1kuEsl91
	 V5re41rwqyhy+SJvZwwtWR7von7g+9G7S7f1KLxQBKrbf+XpjIvmIVXor5In8MEII9
	 OyB/dIrvjQJV++iS68bBwcGb8UywSN8gr6CGQjfZOHyf0WsgitDnhElgfrC4NJiDh+
	 vRGXzXcGNiUCGHKWbfAYvJUVymC57E2Nq29MKPVesV53Ji8SB40LSpcfhh9L6A4A1a
	 4McNx6q4/wyIQ==
Message-ID: <sashiko-outbox-267330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 19/20] platform/x86: asus-armoury: pick the eGPU
 activation from the reported GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-20-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-20-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:54:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] platform/x86: asus-armoury: egpu_enable ABI break and silent
  NVIDIA fallback
- [Medium] HID: asus: asus_xgm_get_version() checks descriptor len, not
  received ret
- [Medium] platform/x86: asus-armoury: TOCTOU race sends wrong eGPU
  vendor activation
- [Low] platform/x86: asus-armoury: egpu_enable_current_value_show()
  maps bad DSTS bits
--

commit fe62e4d676a1cef4b4b81f77d8657358aa32a6a2
Author: Denis Benato <denis.benato@linux.dev>

platform/x86: asus-armoury: pick the eGPU activation from the reported GPU

This commit reads the XG Mobile PCI vendor ID in hid-asus, exposes it via
asus-wmi, and changes asus-armoury's egpu_enable attribute from a 0..3 enum
to a boolean that selects the vendor-specific WMI activation value
automatically.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 5c1e68e399b35..db13c12c89f3a 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5415,6 +5430,18 @@ static int asus_xgm_get_version(struct hid_device =
*hdev,
>  	asus_xgm_tlv_str(info->firmware_version, sizeof(info->firmware_version),
>  			 buf, len, ASUS_XGM_TAG_FIRMWARE);
> =20
> +	/*
> +	 * The IDs are stored high byte first. On a captured GC33Y the
> +	 * payload begins 10 de 27 17 21 fb 10 43: NVIDIA 0x10de, device
> +	 * 0x2717, 0x21fb and ASUS 0x1043.
> +	 */
> +	if (len < ASUS_XGM_RESP_PAYLOAD + ASUS_XGM_PCI_ID_LEN)
> +		return -ENODATA;
> +
> +	for (int i =3D 0; i < ASUS_XGM_PCI_ID_COUNT; i++)
> +		info->pci_id[i] =3D get_unaligned_be16(buf + ASUS_XGM_RESP_PAYLOAD +
> +						     i * sizeof(u16));
> +
>  	return 0;
>  }

[Severity: Medium]
Should this check the received byte count in ret instead of the static HID
descriptor size len?

asus_kbd_get_report_locked() returns the actual transfer length on a short
read while zero-padding the rest of buf.  If a short transfer of 3 to 10
bytes carries a valid header, checking len bypasses -ENODATA and decodes
zeroed or truncated bytes into info->pci_id[], causing asus-armoury to
silently fall back to NVIDIA activation (0x0001) on AMD or Intel stations.
Validating min_t(size_t, ret, len) would reject short reads.

[ ... ]

> diff --git a/drivers/platform/asus/asus-armoury.c b/drivers/platform/asus=
/asus-armoury.c
> index a9926c94eea41..544426f2f4d59 100644
> --- a/drivers/platform/asus/asus-armoury.c
> +++ b/drivers/platform/asus/asus-armoury.c

[ ... ]

> @@ -565,13 +567,28 @@ static bool dgpu_disable_group_visible(struct kobje=
ct *kobj)
>  ASUS_WMI_SHOW_INT(dgpu_disable_current_value, asus_armoury.dgpu_disable_=
dev_id);
>  ASUS_ATTR_GROUP_BOOL(dgpu_disable, "dgpu_disable", "Disable the dGPU");
> =20
> -/* Values map for eGPU activation requests. */
> -static u32 egpu_status_map[] =3D {
> -	[0] =3D 0x00000000U,
> -	[1] =3D 0x00000001U,
> -	[2] =3D 0x00000101U,
> -	[3] =3D 0x00000201U,
> -};
> +/*
> + * egpu_default_enable_value() - Activation value for the connected stat=
ion
> + *
> + * The eGPU switch activation value selects the vendor of the external
> + * GPU: 0x0001 activates NVIDIA, 0x0101 AMD and 0x0201 Intel. Pick the
> + * value matching the GPU vendor reported for the connected station,
> + * and fall back to NVIDIA when no vendor has been reported. The caller
> + * holds egpu_mutex. asus_wmi_egpu_vendor() takes egpu_vendor_lock.
> + *
> + * Return: the activation value for the reported GPU vendor
> + */
> +static u32 egpu_default_enable_value(void)
> +{
> +	switch (asus_wmi_egpu_vendor()) {
> +	case PCI_VENDOR_ID_ATI:
> +		return 0x0101;
> +	case PCI_VENDOR_ID_INTEL:
> +		return 0x0201;
> +	default:
> +		return 0x0001;
> +	}
> +}
> =20
>  /*
>   * armoury_pci_rescan() - Performs a PCI rescan
> @@ -605,11 +622,17 @@ static ssize_t egpu_enable_current_value_store(stru=
ct kobject *kobj, struct kobj
>  	if (err)
>  		return err;
> =20
> -	if (requested >=3D ARRAY_SIZE(egpu_status_map))
> +	if (requested > 1)
>  		return -EINVAL;
> -	enable =3D egpu_status_map[requested];

[Severity: High]
Does narrowing egpu_enable from 0;1;2;3 to 0;1 break the existing sysfs ABI
while causing AMD and Intel stations to silently receive the NVIDIA
activation value (0x0001)?

Since commit f99eb098090e ("platform/x86: asus-armoury: move existing tunin=
gs
to asus-armoury module"), egpu_enable has accepted 2 (AMD) and 3 (Intel).
Rejecting requested > 1 with -EINVAL breaks any userspace that writes those
values and removes the only manual override.

With manual selection gone, egpu_default_enable_value() sends 0x0001
whenever asus_wmi_egpu_vendor() returns 0, even though a wrong activation
value must not be sent.  The reported vendor stays 0 when CONFIG_HID_ASUS is
not built or bound (CONFIG_ASUS_ARMOURY does not depend on it), when an AMD
or Intel station falls outside the two USB product IDs and GC31/GC32/GC33
model filter in hid-asus, or when the single unretried
asus_xgm_get_version() query fails.

> =20
>  	scoped_guard(mutex, &asus_armoury.egpu_mutex) {
> +		/*
> +		 * 0 deactivates the eGPU. 1 activates it with the value for
> +		 * the GPU reported for the connected station. Read that
> +		 * vendor in this section.
> +		 */
> +		enable =3D requested ? egpu_default_enable_value() : 0;
> +
>  		/* Ensure the eGPU is connected before attempting to activate it. */
>  		if (enable) {
>  			err =3D armoury_get_devstate(NULL, &result, ASUS_WMI_DEVID_EGPU_CONNE=
CTED);

[Severity: Medium]
Can a race with asynchronous HID probing or removal cause
egpu_enable_current_value_store() to send the wrong vendor activation code?

egpu_mutex only serializes armoury sysfs accesses, not hid-asus probe or
remove, and egpu_vendor_lock is dropped as soon as asus_wmi_egpu_vendor()
returns.  On attach or boot, ASUS_WMI_DEVID_EGPU_CONNECTED can already
report 1 while asus_xgm_init() is still running HID queries and ssleep(1)
retries:

CPU0 (sysfs store)                    CPU1 (USB HID probe)
                                      asus_probe() -> asus_xgm_init()
                                        asus_xgm_get_identity()
                                        ssleep(1) ...
egpu_enable_current_value_store()
  lock(&egpu_mutex)
  egpu_default_enable_value()
    asus_wmi_egpu_vendor() -> 0
  armoury_get_devstate(CONNECTED)
  armoury_set_devstate(0x0001)
    <-- wrong vendor sent
                                        asus_xgm_get_version()
                                        asus_wmi_egpu_set_vendor(0x1002)

An activation write in that window sends 0x0001 (NVIDIA) to an AMD or Intel
station.  Likewise, a concurrent asus_remove() or rebind can clear or change
the vendor after egpu_default_enable_value() reads it and before
armoury_set_devstate() runs.

> @@ -688,7 +711,7 @@ static ssize_t egpu_enable_current_value_store(struct=
 kobject *kobj, struct kobj
>  static ssize_t egpu_enable_current_value_show(struct kobject *kobj, stru=
ct kobj_attribute *attr,
>  						char *buf)
>  {
> -	int i, err;
> +	int err;
>  	u32 status;
> =20
>  	scoped_guard(mutex, &asus_armoury.egpu_mutex) {
> @@ -697,18 +720,7 @@ static ssize_t egpu_enable_current_value_show(struct=
 kobject *kobj, struct kobj_
>  			return err;
>  	}
> =20
> -	for (i =3D 0; i < ARRAY_SIZE(egpu_status_map); i++) {
> -		if (egpu_status_map[i] =3D=3D status)
> -			return sysfs_emit(buf, "%u\n", i);
> -	}
> -
> -	return -EIO;
> -}
> -
> -static ssize_t egpu_enable_possible_values_show(struct kobject *kobj, st=
ruct kobj_attribute *attr,
> -						char *buf)
> -{
> -	return armoury_attr_enum_list(buf, ARRAY_SIZE(egpu_status_map));
> +	return sysfs_emit(buf, "%u\n", status !=3D 0);
>  }

[Severity: Low]
Can returning status !=3D 0 here misreport unexpected WMI DSTS bits as an
enabled eGPU?

armoury_get_devstate() clears only ASUS_WMI_DSTS_PRESENCE_BIT, leaving
ASUS_WMI_DSTS_UNKNOWN_BIT and upper DSTS flag bits intact.  Whereas the old
lookup returned -EIO on unexpected values and asus_wmi_get_devstate_bits()
rejects ASUS_WMI_DSTS_UNKNOWN_BIT and masks with ASUS_WMI_DSTS_STATUS_BIT,
this treats any non-zero bit pattern as 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D19
