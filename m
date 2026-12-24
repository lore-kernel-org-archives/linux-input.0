Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149897;
	b=aWrVUXTYBpr1wKQIA3Y7R0Ej0L5veSQliFA+RkvexLN+LYk6Cj7nW48zJRwoQQM/P4s/
	 myOYaddECryvTjqNLgddIbcjRnSG5DPADEIAWsoiLOtUqDJL1wwkK5DI5nG/SbSMtF6l8
	 35RLa9PfUiHldk/aKtAP23Az9+tZaxkXWlmV7SzTctNMNgs+Imh8znEx8mTi28r0jrTIN
	 yBEnBDLudmWaQq6lfp+6NP8BVhfphhe6tYmPiinAKKJTQQs6ML5gq+LD1S6+7Uv2CFtqg
	 9lYVToOle3EM6LhmSw73z30iDKRfIGxYnTZNdxhHzfLvLKlp/Tr39KJ0VfJhk5zkrZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tjnyQXSCC39k3IYDddw4G8L4mYb48oWHw4nXQlNEnd0=;
	b=Yl73lAt/EgAH6eLezxEwWLlRiK+9uL7sDVEagDFFEscfA3WAJEtP8q+0u1LI7STOqjbl
	 JwiHIDfrIFhvICZpuczGoARy9POEsompbe0ALMp5LyIElT02UhPNjVSm/kecgJN0yKEJD
	 W59aklwNkJ6R/Mgz1Ykt1Gy6b7IJxHzZV+ZeYOxV3NLVnh8310MfU+ujcoBszA6GGH8wW
	 kwZFQ0mzEpSvbs3sf4f/MkhXZyf2XIqTwvyxvTzcSVy8gABbq2/jb70w11nzpNgQpnqWM
	 ZGS14VUpcaaKL68QpvQ+zRXmVLoFhtSc5thNX2yrPTvm439JTDElBOVaNuzOAZjPZqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwZAijqZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6129606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 22:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwZAijqZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710901F000DA;
	Thu, 24 Dec 2026 22:04:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149897;
	bh=tjnyQXSCC39k3IYDddw4G8L4mYb48oWHw4nXQlNEnd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AwZAijqZtGR90g2Rl4GpDQouOr7TTRlqXmyafInrOGffRBIdRQm2Ir1a/dZ3U+X5A
	 tIPVUGi88Twk8TPCWxvKHwcanvPjQs8bC7ByjA66bzM5c6Wn0iMc8vDafxrVdKKI6A
	 8rTZtp5Ir7rPxP1DcZZZCdlr+YV4Qa+NLi7Qr1MR/A8pzQJcAaJlJd4tf9IP1D1BWW
	 Kf7snE3Go1hsxSBmoOZwp7vedXsWuwOZnc1K08cURKVUT6vDgPiGraG7C4KisV+aeN
	 Qduesr9DvEkHAwxi8KKe/isQpLdUwSbTD9tnzG2QDDezA30l2pyyG0+lcV6iSbea9p
	 470jzhMKLgjDg==
Message-ID: <sashiko-outbox-287715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] platform/x86: lenovo: Supply Yoga Book actuator
 properties before probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224213413.404893-4-mauriziocasciano7@gmail.com>
References: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
 <20261224213413.404893-4-mauriziocasciano7@gmail.com>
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
Date: Thu, 24 Dec 2026 22:04:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] platform/x86: unsynchronized act->provider race in
  yb1_i2c_notify()
- [Low] platform/x86: split __free(fwnode_handle) declaration in
  yb1_add_properties()
--

commit c2adb808c87336a8b0b7ad579ff7442f03ffc81a
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

platform/x86: lenovo: Supply Yoga Book actuator properties before probe

This commit adds an I2C bus notifier for the Windows Lenovo Yoga Book
YB1-X91F/L models to attach missing software node properties and GPIO
references to the DRV2604 haptic actuators before probe.

Link: https://lore.kernel.org/r/ayys1-Mdc1o_huii@google.com/
Link: https://www.ti.com/lit/ds/symlink/drv2604l.pdf
Link: https://pcsupport.lenovo.com/us/en/products/tablets/yoga-series/yoga-=
book/downloads/ds119813

> diff --git a/drivers/platform/x86/lenovo/yogabook-haptics.c b/drivers/pla=
tform/x86/lenovo/yogabook-haptics.c
> new file mode 100644
> index 0000000000000..b754942b6a7eb
> --- /dev/null
> +++ b/drivers/platform/x86/lenovo/yogabook-haptics.c
> @@ -0,0 +1,109 @@

[ ... ]

> +static int yb1_add_properties(struct device *dev, struct fwnode_handle *=
gpio,
> +			      unsigned int pin)
> +{
> +	const struct property_entry props[] =3D {
> +		PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> +		PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> +		/* Keep the 205 Hz AAC ELV1030A below the overdrive clamp. */
> +		PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
> +		PROPERTY_ENTRY_GPIO("enable-gpios", gpio, pin, GPIO_ACTIVE_HIGH),
> +		{ }
> +	};
> +	struct fwnode_handle *node __free(fwnode_handle) =3D NULL;
> +
> +	node =3D fwnode_create_software_node(props, NULL);

[Severity: Low]
Can node be defined and initialized in a single statement here?  Cleanup
API conventions prefer initializing __free() variables at their definition
rather than setting them to NULL and assigning unconditionally on the next
line, and a single statement gives node the same scope.

[ ... ]

> +static int yb1_i2c_notify(struct notifier_block *nb, unsigned long actio=
n, void *data)
> +{
> +	struct device *dev =3D data;
> +	struct device *provider;
> +	struct yb1_actuator *act;
> +	int ret;
> +
> +	if (action !=3D BUS_NOTIFY_ADD_DEVICE && action !=3D BUS_NOTIFY_REMOVED=
_DEVICE)
> +		return NOTIFY_DONE;
> +
> +	if (!i2c_verify_client(dev))
> +		return NOTIFY_DONE;
> +
> +	/* The I2C device name remains unique through BUS_NOTIFY_REMOVED_DEVICE=
. */
> +	for (act =3D yb1_actuators; act < yb1_actuators + ARRAY_SIZE(yb1_actuat=
ors); act++)
> +		if (!strcmp(dev_name(dev), act->name))
> +			break;
> +	if (act =3D=3D yb1_actuators + ARRAY_SIZE(yb1_actuators))
> +		return NOTIFY_DONE;
> +
> +	if (action =3D=3D BUS_NOTIFY_REMOVED_DEVICE) {
> +		put_device(act->provider);
> +		act->provider =3D NULL;
> +		return NOTIFY_DONE;
> +	}
> +
> +	if (!has_acpi_companion(dev) || device_property_present(dev, "mode"))
> +		return NOTIFY_DONE;
> +
> +	provider =3D acpi_bus_find_device_by_name(act->controller);
> +	if (!provider) {
> +		dev_err(dev, "missing GPIO controller %s\n", act->controller);
> +		return NOTIFY_DONE;
> +	}
> +
> +	ret =3D yb1_add_properties(dev, acpi_fwnode_handle(to_acpi_device(provi=
der)), act->pin);
> +	if (ret) {
> +		put_device(provider);
> +		dev_err(dev, "failed to add actuator properties: %d\n", ret);
> +	} else {
> +		/* The software node stores a borrowed ACPI GPIO reference. */
> +		act->provider =3D provider;
> +	}

[Severity: Medium]
Can concurrent add and remove notifications race on act->provider and
either leak or prematurely drop the GPIO provider reference?

bus_notify() invokes blocking_notifier_call_chain() under a shared read
lock on nh->rwsem, so yb1_i2c_notify() can run concurrently.  In addition,
the comment about device name uniqueness is inaccurate: device_del() calls
bus_remove_device(), removing the /sys/bus/i2c/devices/<name> symlink,
before sending BUS_NOTIFY_REMOVED_DEVICE.

If an ACPI overlay or adapter reconfiguration adds a new client with the
same name on a different adapter while the old client is removed
asynchronously via acpi_device_del_work_fn(), the notifications can
overlap:

CPU0                              CPU1
device_del(old_dev)
  bus_remove_device(old_dev)
                                  device_add(new_dev)
                                    yb1_i2c_notify(BUS_NOTIFY_ADD_DEVICE)
                                      act->provider =3D provider_new
                                      <-- leaks old provider ref
  yb1_i2c_notify(BUS_NOTIFY_REMOVED_DEVICE)
    put_device(act->provider)     <-- drops provider_new ref
    act->provider =3D NULL

Here the old provider reference is leaked and provider_new is put while
new_dev's software node still holds a borrowed ACPI GPIO fwnode reference
to it, risking a use-after-free if the provider is later removed.
Serializing actuator state updates with a mutex and tracking the owning
client device so BUS_NOTIFY_REMOVED_DEVICE only drops act->provider for
the matching device would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224213413.4048=
93-1-mauriziocasciano7@gmail.com?part=3D3
