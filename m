Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928353;
	b=hoHQ+dz8Psf9zDtz47BpQDcbt/Y4Wq79qgfIt9dUlPuoq50tUtlQr1xFoAhsgLxMq2rU
	 ENKIrc72BsTpb+HWLdQAzFFZnQWpxKxZXACj5Ku9e+UWzdOSROSQziujFvlKMyFeFnUBZ
	 LwS3KRND+Ycg9ijX7ByARmgb2YNFO9Ph95cN6g/T4jkK+CDQkQGL/z9swuU6V/LmCGnPD
	 hftgIUoC+xjvC1zynd/mdpk8Aht15AmWuKiNT+GvtzJDn/hB9VZfvU8ctnQm7TlVUeK05
	 ddpyOtEHgnjV7iuzSvRywBhiP1QKjZHFHxVRxe68u0/Bqu8US0lTj15HLdpxhD9EBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dN6MFxtrqm6ysww8CahVbD97Oy4Kx7aJEz3A8QwMyoc=;
	b=2KS3FeGHURH9dMVFOsXg//j4IEBh7jkc/GbqPtw1duTcaDQ+AeOXd8a1DwX3jgsGtfRZ
	 JNSJtuCFgtRuzyAbZp4cLNBCJsNyncYJTQlBvm5+0SSL/CDiw5egj4Yxd8EDiwD6wWS0q
	 dij894DyBcXUIWJ2yB3zWV1zNN9jLkeGhtDeVq5eYWLQVTOCqacnnwvahP3qxo14Mwubg
	 emSjfRu/oPhWrtuYjkDDLRL+FpODPvvvVu27her+k9g/CLOPTAlOvFP2iYuZ/MWbo78lu
	 r7BAkobZ/ggIfc1NgnPt4L/+nAU5g4iORZzBDhVQa6VGyGXn+8ekufhz2fRV4PPh53A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MC/aeMpM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B8F606A31A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MC/aeMpM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02AF1F0092B;
	Thu, 10 Dec 2026 18:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928352;
	bh=dN6MFxtrqm6ysww8CahVbD97Oy4Kx7aJEz3A8QwMyoc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MC/aeMpM3kfSZCFg+fVwNnE7W8mgm7Bl9s+yrTRhTL18fF1tQq+6k/4AtmNYGA0+i
	 FnJ1vaMaxTB9sDO40B7mgBMJkY6ZSTHpyR2c38FpvLpNbBLZR3nmHHjC2accRkSoWR
	 f70z++5iHJ0O93T/cnx59XnyB9DS+3g3bTSH62RMvz9FP8Gl6hXx2WQgiYR2R2pO6q
	 eolYcoOnLI1UlR4R5dBlb3/PViKT3U0SD2q58fUlhQOUNHpZhNF9YCQ39YCNH9VHkQ
	 dkVeV18lO3q5fIT93pg5xGiksvU14vNpaNTueuouUcJVF8i0OSEZgJ9n6o/+wkrT4B
	 i+Ml3Dd2E0gPg==
Message-ID: <sashiko-outbox-261873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/15] HID: Add hid-plugin framework for loadable
 plugin modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rong Zhang" <i@rong.moe>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-hid-haptic-kmod-v8-6-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
 <20261211-hid-haptic-kmod-v8-6-5cdd4ade6c42@rong.moe>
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
Date: Thu, 10 Dec 2026 18:45:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: hid_plugin_to_priv() doc omits hid_plugin_prune()
  concurrency limits
- [Low] HID: hid_plugin_register()/hid_plugin_unregister() docs omit
  lifetime rules
--

commit 0095965eae4ebd870cc343777e0ac63c8c8f4218
Author: Rong Zhang <i@rong.moe>

HID: Add hid-plugin framework for loadable plugin modules

This commit introduces the hid-plugin framework so HID drivers can
optionally connect to loadable or built-in plugin modules, request
missing plugin modules asynchronously, and reprobe waiting devices once
a plugin registers.

Link: https://lore.kernel.org/linux-input/auypydfkhx2eg7vp764way4batdilzc35=
inqda3exwzs3tk3ff@oagat6g46zto/

> diff --git a/drivers/hid/hid-plugin.h b/drivers/hid/hid-plugin.h
> new file mode 100644
> index 0000000000000..e3066e1a2a33e
> --- /dev/null
> +++ b/drivers/hid/hid-plugin.h

[ ... ]

> +/**
> + * hid_plugin_to_priv() - Retrieve a plugin's private data
> + * @hdev: HID device
> + * @id: Unique ID of the HID plugin
> + *
> + * Retrieve the private data of a connected HID plugin.
> + *
> + * Context: Any context. Concurrent calls to hid_plugin_connect() or
> + * hid_plugin_disconnect() are forbidden, see also the said methods' con=
text.
> + *
> + * Return: Pointer to the private data of the HID plugin. NULL if the pl=
ugin has
> + * not been connected. ERR_PTR() if the plugin is disabled, disconnected=
 early,
> + * failed to connect, or is just requested.
> + */
> +static __always_inline void *hid_plugin_to_priv(struct hid_device *hdev,=
 enum hid_plugin_id id)
> +{
> +	if (!hid_plugin_is_enabled(id))
> +		return ERR_PTR(-EOPNOTSUPP);
> +
> +	return hdev->plugins[id];
> +}

[Severity: Low]
Should the Context documentation for hid_plugin_to_priv() also forbid
concurrent calls with hid_plugin_prune() and hid_plugin_cleanup()?

__hid_device_probe() calls hid_plugin_prune() after hdrv->probe() returns,
when non-report callbacks such as on_hid_hw_open() or workqueues may
already be active.  __hid_plugin_prune() only holds device_lock and drains
driver_input_lock before freeing private data via plugin->disconnect().

A caller outside probe, remove, or HID input report handling that relies
on "Any context" could race with hid_plugin_prune() or
hid_plugin_cleanup() and hit a use-after-free on the plugin private data.

[ ... ]

> +/**
> + * hid_plugin_register() - Register a plugin
> + * @id: Unique ID of @plugin
> + * @plugin: Pointer to the HID plugin
> + *
> + * This also reprobes all HID devices that have requested the plugin, so=
 that
> + * they can connect to it.
> + *
> + * Context: Any context.
> + *
> + * Return: 0 on success, or an error.
> + */
> +static __always_inline int hid_plugin_register(enum hid_plugin_id id,
> +					       const struct hid_plugin *plugin)
> +{
> +	BUILD_BUG_ON(!hid_plugin_is_enabled(id));
> +
> +	return __hid_plugin_register(id, plugin);
> +}
> +
> +/**
> + * hid_plugin_unregister() - Unregister a plugin
> + * @id: Unique ID of @plugin
> + * @plugin: Pointer to the HID plugin
> + *
> + * Context: Process context.
> + */
> +static __always_inline void hid_plugin_unregister(enum hid_plugin_id id,
> +						  const struct hid_plugin *plugin)

[Severity: Low]
Do the kernel-doc comments for hid_plugin_register() and
hid_plugin_unregister() omit required lifetime and initcall constraints?

hid_plugin_disconnect_with_err() and hid_plugin_reprobe_worker()
dereference hid_plugins[id] without a NULL check, relying on the module
refcount.  Calling hid_plugin_unregister() outside module_exit(), such as
on a module_init() error rollback, can cause a NULL pointer dereference.

In addition, hid_plugin_register() unconditionally promises to reprobe
waiting devices from any context, whereas __hid_plugin_register() skips
reprobing when plugin->owner is NULL and relies on built-in plugins
registering before HID driver probe via subsys_initcall().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-hid-haptic=
-kmod-v8-0-5cdd4ade6c42@rong.moe?part=3D6
