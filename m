Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344562;
	b=0s+OrtHQPDP7anSjEPoJYYWp9p4umZFMqrcST60U07X+kdzXG9BUg7Vh2NSeW5jN08XS
	 ZV0xgOysR6qZjN4CADu7zjY2pGKjBuz4koIDOgXe4jYQzamvRMILGWLrv0ycIG35haAR1
	 T1eATPZ963fdwbO6tRmUdgaQ3XAjiqxydSFHXDKx35JlacsOVNnSuEb7bsFjIjrSrZh4v
	 khAygDPX4G9yhkxUUs9iQwvr2h5UDZJPUuE4BmF/qE31lepHNMewVyXIGiqsHkdIZCpnE
	 GwibZkRn8npTtVGX7WDaZUESPceRz479ZAvDLEy5damNVcWW/maSWO8Ffj5jGnRWVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E1LeBHV+B9vnMnNwro36M0WCCPl2ZxLr6OQSJhgft6I=;
	b=QOWw3h5BBQl81uiVaX1gFfLeGMKRaIZqmWSWrcqx1vd8oJ7awisMQQjjtDBBYUWTtmlF
	 n6CpyxNuokjUONf9EDV2RgFLwLpKWfdw2D4QfDtFj6Z9HKSFtVr2cCyO7t++cjwKtlzi7
	 lUR9I+tzjp8vYUeXaZobLgjetdz28bqOHuokhKrIB+IS3gDpdFKu3Ge+3kpfw4WUdUQEM
	 f3cF4gH8iw/q1oKuxpV1hF+CTLl4aGJjlgapBCAZ0FLL3tkawMexsb1Kl55Th5e9dgn8k
	 qHyAfmZjNushOwjRGtbG0EA0bUV3AFq5gwzoxpoDAk5OSP4Y8i5CO9+G8tqGRE6pFEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6EQwECG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B2B606A31A;
	Sun, 27 Dec 2026 04:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6EQwECG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F551F000D9;
	Sun, 27 Dec 2026 04:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344562;
	bh=E1LeBHV+B9vnMnNwro36M0WCCPl2ZxLr6OQSJhgft6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b6EQwECG5zYjs0S5NNxgZ65L8POunZL0TATzlqa/xWIxdfZwCxMuVae2ACtNX+Qnt
	 O22y9QZNTmwo+M3YhQA5qx0qt3uptNBXtU/QRqc28rbcYIiuFbWjfFAOsil47ZNQrp
	 sCRvBeQrPwq2Tr2sBio+BcTcFa8RL7boaUgwptAkturnnbqPJLoBRGvnOZOJRZHXWc
	 kEgZp+qSSbErthBtbffbnKoq2mO55O7MdSAyZzOOxaO+2bbU94twtt4BwckZpmKU+i
	 9SeWXfC1aI5GfXy8txOL9DxxtPAPJXlstqG9jmWQbyTzZQB3HF1kQ3NExIfNY7gXnu
	 qcKLPEj2LQQxQ==
Message-ID: <sashiko-outbox-289363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 06/48] of: device: Do not report a modalias for
 nodes without a compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-6-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-6-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:09:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] of: of_node_has_modalias() breaks name-only OF module
  autoloading
- [High] of: -ENODEV in of_device_uevent_modalias() breaks direct-return
  bus uevents
- [Medium] of: unnecessary devtree_lock acquisitions in
  of_device_*modalias()
- [Low] of: TOCTOU race between of_node_has_modalias() and of_modalias()
--

commit f11f39613faa8e41d2ebd4237e4aa5ac97e0f1d7
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

of: device: Do not report a modalias for nodes without a compatible

This commit adds of_node_has_modalias() and makes of_device_modalias() and
of_device_uevent_modalias() return -ENODEV when a device's of_node has
neither a compatible nor a device_type property, allowing bus code to fall
back to its own modalias.

> diff --git a/drivers/of/device.c b/drivers/of/device.c
> index b3dc78f2fa3aa..a2f5d19b03074 100644
> --- a/drivers/of/device.c
> +++ b/drivers/of/device.c
> @@ -181,6 +181,12 @@ const void *of_device_get_match_data(const struct de=
vice *dev)
>  }
>  EXPORT_SYMBOL(of_device_get_match_data);
> =20
> +/* Nodes holding only the configuration of a device can't be used to mat=
ch it */
> +static bool of_node_has_modalias(const struct device_node *np)
> +{
> +	return of_property_present(np, "compatible") || of_node_get_device_type=
(np);
> +}
> +

[Severity: High]
Does rejecting nodes without compatible or device_type cause a regression in
module autoloading for devices that match solely by node name?

scripts/mod/file2alias.c:do_of_entry() emits of:N<name>T* aliases for
of_device_id entries that specify only .name, which matches the
of:N<name>T(null) string produced by of_modalias().  of_match_device() and
of_request_module() also continue to match name-only nodes.

On LEON SPARC systems, AMBA PnP PROM nodes (such as GAISLER_GRCAN in
drivers/net/can/grcan.c) have neither compatible nor device_type, and
scan_one_device() names each platform_device after its 8-hex-digit phandle.
Returning -ENODEV causes platform_uevent() and modalias_show() to fall back
to platform:<phandle>, which no driver matches, breaking automatic module
loading.

Using an explicit per-device opt-out (such as dev_of_node_reused() or a
dedicated device flag) would avoid breaking name-only OF nodes.

> @@ -191,7 +197,7 @@ ssize_t of_device_modalias(struct device *dev, char *=
str, ssize_t len)
>  {
>  	ssize_t sl;
> =20
> -	if (!dev || !dev->of_node || dev_of_node_reused(dev))
> +	if (!dev || !of_node_has_modalias(dev->of_node) || dev_of_node_reused(d=
ev))
>  		return -ENODEV;
> =20
>  	sl =3D of_modalias(dev->of_node, str, len - 2);

[Severity: Medium]
Does dropping the !dev->of_node fast path and calling of_node_has_modalias()
before dev_of_node_reused(dev) introduce unnecessary devtree_lock contention
here and in of_device_uevent_modalias()?

of_find_property() takes the global IRQ-disabling devtree_lock before
__of_find_property() checks if (!np).  On CONFIG_OF kernels where platform
or I2C devices have a NULL dev->of_node (such as arm64 ACPI servers), every
modalias or uevent read now acquires devtree_lock twice instead of returning
immediately, and reused-node or normal DT devices also take extra
devtree_lock round-trips.

Checking !dev->of_node || dev_of_node_reused(dev) before
of_node_has_modalias() (and guarding if (!np) inside it) avoids the extra
lock acquisitions.

> @@ -253,7 +259,7 @@ int of_device_uevent_modalias(const struct device *de=
v, struct kobj_uevent_env *
>  {
>  	int sl;
> =20
> -	if ((!dev) || (!dev->of_node) || dev_of_node_reused(dev))
> +	if (!dev || !of_node_has_modalias(dev->of_node) || dev_of_node_reused(d=
ev))
>  		return -ENODEV;
> =20
>  	/* Devicetree modalias is tricky, we add it in 2 steps */

[Severity: High]
Does returning -ENODEV here break uevent delivery for buses that forward
of_device_uevent_modalias() directly without a fallback?

macio_device_modalias() in drivers/macintosh/macio_asic.c (and similarly
ibmebus_bus_modalias(), sunxi_rsb_device_modalias(), and
dp_aux_ep_dev_modalias()) returns of_device_uevent_modalias() directly from
bus->uevent.  When dev_uevent() propagates -ENODEV for a node lacking
compatible and device_type, kobject_uevent_env() aborts before broadcasting
the netlink uevent or setting state_add_uevent_sent, and uevent_show()
returns an empty file.  Direct-return modalias_show() callbacks on those
buses also fail with -ENODEV.

[Severity: Low]
Can a concurrent property removal under CONFIG_OF_DYNAMIC race between
of_node_has_modalias() and of_modalias()?

CPU0                              CPU1
of_device_uevent_modalias()
  of_node_has_modalias()
    of_property_present() -> true
                                  of_overlay_remove()
                                    ...
                                      __of_remove_property()
  add_uevent_var(env, "MODALIAS=3D")
  of_modalias()  <-- emits of:N<name>T(null)

of_node_has_modalias() and of_modalias() each acquire and release
devtree_lock independently, without holding of_mutex across both calls.  If
compatible or device_type is unlinked in that window,
of_device_uevent_modalias() (and of_device_modalias()) still emits
of:N<name>T(null) instead of returning -ENODEV.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D6
