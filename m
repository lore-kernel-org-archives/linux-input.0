Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304663;
	b=UW/VGCDny8vluNnpkxgOfxLdcSwzyYdwDSD+PkMZwSMMsGzMlXj5GgZfkItbnAtrSDT5
	 ZgyIgVfp5vlvuku8cpk7oKKNSA0noGMW873QXYaIXD0xY1b/gDYHMOvfunkhv9E8/vpv5
	 dKqB01Ye50F0mJmaG4DEnENj7nNPYzQtWym/lQbvptzAMtGRJNzWR9INLxicpLfAIygqG
	 dcwg8WuOYKq/G+NG39Ku9fMX1snhf52Js63gZyC279tJRQvFKRahTRIj1v5JeW0M/wkkD
	 oQLmoTDxJrNguQSUBRj6J9E3eC2BGC2/aE3qadO3LcW1ydtuZcyw9mnL6LMWc1p55Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/D+loKCtNFBWLMnf/+u/xi/U5voGJY+1be8ZXgpLG98=;
	b=1BeBaCOPhwtZ3JXRiN7PwwXvikl+60F2Pa6YyYG6ceYgtLxJBOG/dJKyM5ogpFzFdmQC
	 6ybgPCTeMN6XtNmUeBilpps1Ng+sb//bsGVEyc3wnQa501sefGRDifYJQyh8l+GACLGsa
	 i3Xm7Sfw2EeICGWksHBwpGgYzqLvocJ6YCcRbkiJZLiXmB/1FOcb2ykxwh/BH2nq0aD/p
	 XnQo5C3lGF309+52WOAKo4jzsHCMafzZi2I6RDQvrJ9ujD9Oo13MpjRNQ+avJRzn1F+LL
	 smipJMJ0soTQHNJQ9BelTR39kJIQH4CRoRtpAVmgHlM2n9bZUi/3gQM4+z5ouJPpACw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMiexFsK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6210B606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMiexFsK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D19031F00936;
	Tue, 15 Dec 2026 03:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304663;
	bh=/D+loKCtNFBWLMnf/+u/xi/U5voGJY+1be8ZXgpLG98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IMiexFsKOZ4W7hBLh9c13fzx7ejJQoAx6FiJfLwKDFgG+jX16UOtQBUlMwrM5N2tS
	 0RinkAIkUTUrDW+hez9yKZbccHh8sLRW6ePV9BtSpIZa/r9vhSZgojzC/GZ2OOG9rz
	 eAnVySqCQad7Dg0fU6DdDo0jX4EQ+1d688jUYPbP4qNYN+XJPlT4JOoCgOjA9JCDE5
	 s5d6ieN1JbtHiaH2M8qYJqA6Kfq4iluLYnkqWywCI3E6yNczVUKsAFfkiN7PA4Pi4K
	 H/NRsP5JBLWx0ze7JcnBQnc8JuufIa3N4c44b7VpQj3Uc7Wy+huHZQXqGOvpsS/PfL
	 58JneOSBDtVEA==
Message-ID: <sashiko-outbox-269908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 18/20] platform/x86: asus-armoury: pick the eGPU
 activation from the reported GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-19-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-19-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:17:42 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] platform/x86: asus-armoury: stray prose line after
  Signed-off-by trailer
- [High] platform/x86: asus-armoury: egpu_enable ABI break and silent
  NVIDIA fallback
- [Medium] HID: asus: unretried asus_xgm_get_version() publishes vendor
  0 on error
- [Medium] platform/x86: asus-armoury: TOCTOU race sends wrong eGPU
  vendor activation
- [Low] HID: asus: TLV parsing precedes length check and scans PCI ID
  prefix
- [Low] platform/x86: asus-armoury: egpu_enable_current_value_show()
  accepts bad bits
--

commit c0e3d7267756439a6bc24732b7ddae678bad4311
Author: Denis Benato <denis.benato@linux.dev>

> platform/x86: asus-armoury: pick the eGPU activation from the reported GPU
>
> The egpu_enable attribute used to take four values. The WMI method
> returned 1 for every one of them, so that return never said which
> activation had been used. The extra values stayed while the right
> choice was still unknown. It is known now: 0x0001 is NVIDIA, 0x0101
> is AMD and 0x0201 is Intel, and a wrong value must not be sent. The
> tools that drive this attribute only write 1, so the AMD and Intel
> values were unused unless someone requested them by hand.
>
> Writing 0 turns the eGPU off and writing 1 turns it on. The value
> sent for 1 is the one that matches the GPU vendor of the connected
> station, or NVIDIA when no vendor has been reported.
>
> hid-asus reads that vendor from the station version query and reports
> it through asus-wmi. Removing the station stores 0, which restores
> the default. One mutex serializes the report. The connector is
> proprietary, so only one XG Mobile can be attached, and one vendor
> word is the whole state. The armoury store reads it while holding
> egpu_mutex, in the same section as the WMI call.
>
> Signed-off-by: Denis Benato <denis.benato@linux.dev>
> The attribute stays a bool: 0 deactivates, 1 activates with the value for=
 the reported GPU vendor. To my knowledge nobody has ever written a value d=
ifferent from 1, and an unsuitable activation value has unknown consequence=
s.

[Severity: High]
There is an unwrapped prose sentence immediately after Signed-off-by with no
blank line.  This breaks Git trailer block parsing (git interpret-trailers,
b4, checkpatch.pl) and puts body text after the DCO sign-off.  Should this
line be deleted or moved above Signed-off-by and wrapped to 75 columns?

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index ac2bb99822c8b..550085b07ba14 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5550,6 +5565,18 @@ static int asus_xgm_get_version(struct hid_device =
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

[Severity: Low]
Can a truncated response populate info->generation and info->firmware_versi=
on
before returning -ENODATA?  asus_xgm_init() treats a version query failure =
as
non-fatal and still creates the sysfs group without clearing those fields, =
so
malformed strings from a rejected packet can be exposed in sysfs.

Also, asus_xgm_tlv_str() starts scanning at buf + ASUS_XGM_RESP_PAYLOAD
instead of skipping the 8-byte PCI ID prefix (ASUS_XGM_PCI_ID_LEN), so PCI =
ID
bytes that match GEN or VER followed by a small byte can be accepted as bog=
us
TLV fields.  Checking len first and starting the TLV scan after the PCI ID
prefix would avoid both.

[ ... ]

> @@ -5952,6 +5979,8 @@ static int asus_xgm_init(struct hid_device *hdev, s=
truct asus_drvdata *drvdata)
>  		hid_info(hdev, "XG Mobile: firmware %s, generation %s\n",
>  			 info->firmware_version, info->generation);
> =20
> +	asus_wmi_egpu_set_vendor(info->pci_id[ASUS_XGM_PCI_VENDOR]);
> +
>  	/*
>  	 * The attribute group is not devm-managed: a creation failure is
>  	 * fatal and unwound through asus_xgm_init_err, while on the unbind

[Severity: Medium]
Can a single dropped HID transfer in asus_xgm_get_version() leave the
reported vendor stuck at 0 for the whole attachment?

Earlier in asus_xgm_init(), asus_xgm_get_identity() is retried three times
with ssleep(1) because stations can drop feature transfers during probe.
asus_xgm_get_version() runs only once without retries, ignores errors, and
asus_wmi_egpu_set_vendor() still publishes 0, which causes
egpu_default_enable_value() to send the NVIDIA activation value (0x0001) to
an AMD or Intel station.

> diff --git a/drivers/platform/asus/asus-armoury.c b/drivers/platform/asus=
/asus-armoury.c
> index a9926c94eea41..c058e4ca3ace3 100644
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
> @@ -605,11 +622,20 @@ static ssize_t egpu_enable_current_value_store(stru=
ct kobject *kobj, struct kobj
>  	if (err)
>  		return err;
> =20
> -	if (requested >=3D ARRAY_SIZE(egpu_status_map))
> +	if (requested > 1)
>  		return -EINVAL;
> -	enable =3D egpu_status_map[requested];

[Severity: High]
Does this break the existing egpu_enable sysfs ABI while removing the only
fallback for AMD and Intel stations when hid-asus has not reported a vendor?

Since commit f99eb098090e ("platform/x86: asus-armoury: move existing tunin=
gs
to asus-armoury module"), egpu_enable exposed possible_values 0;1;2;3 and
accepted 2 (AMD, 0x0101) and 3 (Intel, 0x0201).  Rejecting requested > 1 wi=
th
-EINVAL and switching to ASUS_ATTR_GROUP_BOOL breaks callers that write 2 or
3.

At the same time, egpu_default_enable_value() falls back to NVIDIA (0x0001)
whenever asus_wmi_egpu_vendor() returns 0.  That happens when CONFIG_HID_AS=
US
is disabled or unloaded (CONFIG_ASUS_ARMOURY does not depend on it), for
stations outside the two USB PIDs and GC31/GC32/GC33 model check in
hid-asus, or if asus_xgm_init() fails during sysfs or LED setup and resets
the vendor to 0, causing AMD or Intel hardware to receive the wrong NVIDIA
activation code with no manual override.

>  	scoped_guard(mutex, &asus_armoury.egpu_mutex) {
> +		/*
> +		 * 0 deactivates the eGPU, 1 activates it with the value for
> +		 * the GPU reported for the connected station; read that
> +		 * vendor in this section. To my knowledge nobody has ever
> +		 * written a value different from 1, and sending an activation
> +		 * value not suitable for the connected hardware has unknown
> +		 * consequences, so this stays a bool.
> +		 */
> +		enable =3D requested ? egpu_default_enable_value() : 0;
> +
>  		/* Ensure the eGPU is connected before attempting to activate it. */
>  		if (enable) {
>  			err =3D armoury_get_devstate(NULL, &result, ASUS_WMI_DEVID_EGPU_CONNE=
CTED);

[Severity: Medium]
Can egpu_enable_current_value_store() race with asynchronous USB HID probe =
or
remove in hid-asus and send the wrong vendor activation value?

When an AMD or Intel station is attached, EC/ACPI asserts
ASUS_WMI_DEVID_EGPU_CONNECTED right away while asus_probe() runs
asynchronously and may sleep up to two seconds in asus_xgm_init() before
reporting the vendor:

CPU0                              CPU1
asus_probe()
  asus_xgm_init()
    asus_xgm_get_identity()
      ssleep(1)
                                  egpu_enable_current_value_store()
                                    mutex_lock(&egpu_mutex)
                                    egpu_default_enable_value()
                                      asus_wmi_egpu_vendor()  <-- reads 0
                                    armoury_get_devstate(EGPU_CONNECTED)
                                    armoury_set_devstate(0x0001)
                                      <-- sends NVIDIA code to AMD/Intel
    asus_wmi_egpu_set_vendor(...)

Because egpu_vendor_lock is released as soon as asus_wmi_egpu_vendor()
returns and asus_wmi_egpu_set_vendor() does not take egpu_mutex, a concurre=
nt
asus_remove() or USB rebind can also clear or change egpu_gpu_vendor between
reading the vendor and calling armoury_set_devstate().

[ ... ]

> @@ -697,18 +723,8 @@ static ssize_t egpu_enable_current_value_show(struct=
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
> +	/* With the presence bit cleared the WMI value is only ever 0 or 1. */
> +	return sysfs_emit(buf, "%u\n", status !=3D 0);
>  }

[Severity: Low]
Can status !=3D 0 report an eGPU as enabled when firmware returns unexpected
DSTS flags with ASUS_WMI_DSTS_STATUS_BIT clear?

armoury_get_devstate() only strips ASUS_WMI_DSTS_PRESENCE_BIT, leaving
ASUS_WMI_DSTS_UNKNOWN_BIT and upper metadata bits intact.  Previously this
function returned -EIO for unexpected values, and asus_wmi_get_devstate_bit=
s()
in drivers/platform/asus/asus-wmi.c rejects ASUS_WMI_DSTS_UNKNOWN_BIT with
-ENODEV and masks with ASUS_WMI_DSTS_STATUS_BIT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D18
