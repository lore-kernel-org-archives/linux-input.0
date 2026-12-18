Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604833;
	b=SPtGR3hriMAqe2U0BaSya9/gSOPX5bzkCkeUik0Hbpk9ZEiGg2//434TjVQpgJ/DqmcP
	 KtV3frcBZWsnYju58ue5mlkxiUoLxAx9vzFCKSdVshaJnZuKhPGd9ogw8amTt3jYb+0+5
	 Nr5ogwOQsxroOzHhgDibDnkpRli4ltN/kUoNPfFDJ7KCF4VbNxP3ONf6pJDayzdAP3vjo
	 SFRArvs1fj9cj5crC/vHdLX9aysrgbeoLZMpvAaSptCXTUfCRAzF8iMmotZjWzzYitmqQ
	 4q4znEYK53Uo0V4VgjeITs30tGMpbZzY7acdnRxOERk1lZnSEwkln1GqwL8U4yTKL7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9RM7372aptPe3ndxl4poJZcQHX5RouZf6eKFP6uF37g=;
	b=GKzxke3Efkpc7cuSx5TmtHfZD5jPRBKb8se/+bwrMvlBx2OIZyESVUbtS1eK1qgVYp/0
	 /R8LOFAGr8vTqhmchFqMdT53aZxs5m78zD8VBrCxuOT14MMBxFikySIreezvy8g+UEVcD
	 d1ZNxit7flpzoRBl7CngEnVn90FxGrzkcnBKQrnBJFOGFsndYzYN1Mvz+6CYUzlhktqeG
	 a5j30fb1CbXWdZG+gnyXOXfHzNQfE7IWmEU88/isL7aYaOjNVs7GyvI7Ee7i8D0CzZzkK
	 q7qs08v5wDiV8MK97ymd8nF+bRwIVSaWsUyga0DCkOezqCxfHxAxHP2pEE92Bb2dfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNV6ZttO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D72606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNV6ZttO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35BA1F000DB;
	Fri, 18 Dec 2026 14:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604833;
	bh=9RM7372aptPe3ndxl4poJZcQHX5RouZf6eKFP6uF37g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cNV6ZttOK/4UqZ0cLgwmuSOeDHSF30B1IG9ERJviyqn9P4+0f9Iq7fZeGx6edqD8D
	 9DjG6djUGTxpEAs6pkbfs8Xt2uAxKZokOO3DZOtPSvHda87jO5bDDYNLgQts2w5ORE
	 1GtRyE2n/vv7vba4LtRn+NzWrj8ZF1FWYGY0WY10/O1pH8T+OluUdjxBCksV742JUo
	 3Ni4rrdef8Pkw08fCFp9k2tgQ9GrXzoVt2g8HGhRGSrHcb7JMZiBTNRJMovLC2qJMp
	 Ym4t5DnxfT4+Rx9mgDPSep0scd+Xe410cnkEx4IwdiZLXrjS7mzYn3klhWC4sFNGn0
	 C5UcfFESsZ+iQ==
Message-ID: <sashiko-outbox-277944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 18/20] platform/x86: asus-armoury: pick the eGPU
 activation from the reported GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-19-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-19-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:40:32 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] platform/x86: asus-armoury: egpu_enable ABI break and silent
  NVIDIA fallback
- [Medium] HID: asus: unretried asus_xgm_get_version() publishes vendor
  0 on failure
- [Medium] platform/x86: asus-armoury: probe/remove race sends wrong
  eGPU activation
- [Low] HID: asus: TLV parsing before length check and inside PCI ID
  prefix
--

commit c1af1e9c708a74f61f5a9fb4be6bee7be1bfd4bc
Author: Denis Benato <denis.benato@linux.dev>

platform/x86: asus-armoury: pick the eGPU activation from the reported GPU

This commit reads the external GPU's PCI vendor ID from the XG Mobile
version query in hid-asus, exposes it through asus-wmi, and changes
asus-armoury's egpu_enable attribute from a 0-3 enum to a boolean that
selects the vendor-specific WMI activation value automatically.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index bbb4a0ded500e..fc993e5b5986f 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5551,6 +5566,18 @@ static int asus_xgm_get_version(struct hid_device =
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
Should the minimum payload length check run before parsing the TLV fields?

asus_xgm_init() treats a negative return from asus_xgm_get_version() as
non-fatal and still registers the sysfs group, so a truncated response can
leave malformed strings in info->generation and info->firmware_version
before -ENODATA is returned.

Also, asus_xgm_tlv_str() starts scanning at buf + ASUS_XGM_RESP_PAYLOAD,
inside the 8-byte binary PCI ID prefix.  Checking len first and starting
the TLV scan after ASUS_XGM_PCI_ID_LEN avoids both partial mutation on
error and false tag matches inside the PCI ID bytes.

[ ... ]

> @@ -5953,6 +5980,8 @@ static int asus_xgm_init(struct hid_device *hdev, s=
truct asus_drvdata *drvdata)
>  		hid_info(hdev, "XG Mobile: firmware %s, generation %s\n",
>  			 info->firmware_version, info->generation);
> =20
> +	asus_wmi_egpu_set_vendor(info->pci_id[ASUS_XGM_PCI_VENDOR]);
> +

[Severity: Medium]
Can a single transient failure in asus_xgm_get_version() leave an AMD or
Intel station reporting vendor 0 for its entire attachment?

Just above this, asus_xgm_init() retries asus_xgm_get_identity() three
times with ssleep(1) because XG Mobile HID transfers can drop during probe.
asus_xgm_get_version() runs only once, and on failure asus_xgm_init() logs
a warning and still calls asus_wmi_egpu_set_vendor(0), so a later
egpu_enable write sends the NVIDIA activation value (0x0001) instead of
0x0101 or 0x0201.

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

[ ... ]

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
Does rejecting values 2 and 3 here break the existing egpu_enable sysfs ABI
while silently sending the wrong activation value when no vendor is
reported?

Since commit f99eb098090e ("platform/x86: asus-armoury: move existing
tunings to asus-armoury module"), egpu_enable exposed possible_values as
0;1;2;3 and accepted 2 (AMD) and 3 (Intel).  Switching to
ASUS_ATTR_GROUP_BOOL and rejecting requested > 1 removes that override.

At the same time, egpu_default_enable_value() falls back to 0x0001 (NVIDIA)
whenever asus_wmi_egpu_vendor() returns 0.  That happens when
CONFIG_HID_ASUS is disabled or unloaded, since CONFIG_ASUS_ARMOURY does not
depend on or imply it.

It also happens for stations outside the two hardcoded USB PIDs and
GC31/GC32/GC33 model list in hid-asus, or when asus_xgm_init() unwinds
through asus_wmi_egpu_set_vendor(0) on a sysfs or LED init error.  In each
case an AMD or Intel station silently receives the NVIDIA activation value.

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
Can egpu_enable_current_value_store() race with USB HID probing or removal
and send 0x0001 to an AMD or Intel station?

egpu_mutex only serializes concurrent armoury writes, and egpu_vendor_lock
in asus-wmi is dropped as soon as asus_wmi_egpu_vendor() returns.  When a
station is plugged in, EC/ACPI reports EGPU_CONNECTED immediately while
hid-asus probes asynchronously (with up to two ssleep(1) retries):

CPU0                                CPU1
egpu_enable_current_value_store()   asus_probe() -> asus_xgm_init()
  lock(&egpu_mutex)                   asus_xgm_get_identity() ...
  egpu_default_enable_value()
    asus_wmi_egpu_vendor() -> 0
  enable =3D 0x0001
  armoury_get_devstate(...EGPU_CONNECTED) -> 1
  armoury_set_devstate(..., 0x0001)  <-- wrong vendor sent to AMD/Intel eGPU
                                      asus_xgm_get_version()
                                      asus_wmi_egpu_set_vendor(0x1002)

The same mismatch happens if asus_remove() clears the vendor to 0 during a
USB reset or driver unbind while the station stays physically connected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D18
