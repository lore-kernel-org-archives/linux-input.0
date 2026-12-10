Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929467;
	b=XiCCK0IBwrgGQt4s0jLvcvk3sRf9MxATwY6wiWM4mjiNl4llh+pTNMylMElNJn1jNS/I
	 IhXMYEtd9cVLO+5yLgRc6es9gEesqN6yIbiIkPIvH1ZSk+DXr1YsbLJe0s2UKdNbj0C/H
	 QjTF68ute65kpj9i/MHbcSUuWlwQ96i5deO6tv9m/q/JTMzFjp5YtZXl8tUPhQbMF5C+b
	 yYscyAeq2QpSl0AXz4xDHQt0v/bXbY//jV29VkalLWmpVmg1xjWxdl1IHJmEOlTsXzNVf
	 hDHQpXLGlSAmGVDICpglEXPlqsQOshg8MJnDl7VibG69sPRNK7JDPUlC4erpaohOdGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929467;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uZRvl8t8uDKoLW+q1pGoOfN7Nix6DCLJ7BdNLXui4YI=;
	b=VbU3BRL9rA+tiNKA4y1mrdliELLjtym5pP729tA0zhRJ2WAhX7ce8x/TQeMJF7zI8cc4
	 fOZfohheNH76hDGbXAITik/ZmMzCPSRO9q7IpVSVQWUdT6Dhs8Mzw1FQpDFchpWUW1+HK
	 FIS6fymZuFcG3W/25eTcJsd5n4vATYFC8nRfoiFETzoIOHE32vPAO/SN2OMtOcIfoN+ER
	 nCgvupaE09s1TDc2yxMkn3cIXMxaX1FiRr8uXRd/QvE9V1mYLyklNE8Jphgwpq9TmDoEs
	 lmM0atBnDN1/NiXeJCdm5FKabHqCFamkYsNAPExCY/Em7FIkBbftTZiMxHcTpBpTfaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOMBhma2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41F1606A31A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOMBhma2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2331F0092B;
	Thu, 10 Dec 2026 19:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929467;
	bh=uZRvl8t8uDKoLW+q1pGoOfN7Nix6DCLJ7BdNLXui4YI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mOMBhma2LHhiArsrVbCIOv3LIEzRoqoWo77o0rv56e+hoMJeaIKu+exY0AS6x3EP0
	 XfKekL3+yrrkWiCrknCIhOW6eX023Th1YhSdF+gt0mWerBXV+SwZWe7fwtXyiUIJp2
	 8844yTQLUfBjmDOFmHj1wAeKjhdER/iA0Ybs3nOUV37HMQAEVWx6oIMxbslpPhVm+g
	 dM+u3qt7+6OP8nRjzN4YexduwD1VwA4icsZwlcv77bMniEB2ybKFdgPp6ga4WBFnbg
	 xVmqaYa2gBTglRDimG/Rqwp1nJvy7ld9plgRLnR1LtWxtTx6cmt8MjhkiD1wiU+kyS
	 OatI2S1nSuA1A==
Message-ID: <sashiko-outbox-261888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/15] HID: haptic: Convert to a loadable plugin
 module
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rong Zhang" <i@rong.moe>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-hid-haptic-kmod-v8-7-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
 <20261211-hid-haptic-kmod-v8-7-5cdd4ade6c42@rong.moe>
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
Date: Thu, 10 Dec 2026 19:04:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: hid_device_io_start() in report_features() runs
  raw_event() during probe
- [Medium] HID: input: report_features() ignores HID_CONNECT_FF for
  hid-haptic
--

commit 54e879af13d80b7f17a19801b47bf8f2b9da032c
Author: Rong Zhang <i@rong.moe>

HID: haptic: Convert to a loadable plugin module

This commit converts hid-haptic into a loadable hid-plugin module and moves
its feature mapping, input mapping, and FF registration hooks from
hid-multitouch into hid-input.

Link: https://lore.kernel.org/linux-input/auypydfkhx2eg7vp764way4batdilzc35=
inqda3exwzs3tk3ff@oagat6g46zto/

[ ... ]

> diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
> index 80cdd2f2beffe..5c7a69b7f2fab 100644
> --- a/drivers/hid/hid-input.c
> +++ b/drivers/hid/hid-input.c

[ ... ]

> @@ -2054,6 +2066,8 @@ static void report_features(struct hid_device *hid)
>  					hidinput_setup_battery(hid, HID_FEATURE_REPORT,
>  							       rep->field[i], false);
> =20
> +				hid_haptic_feature_mapping(hid, rep->field[i], usage);
> +
>  				if (drv->feature_mapping)
>  					drv->feature_mapping(hid, rep->field[i], usage);
>  			}

[Severity: High]
Can calling hid_haptic_feature_mapping() here invoke a driver's raw_event()
callback while it is still inside hid_hw_start()?

report_features() runs during hidinput_connect() -> hid_connect() ->
hid_hw_start() for every HID driver that connects to hid-input, before
input_mapping(), input_configured(), and any post-hid_hw_start() probe
setup.  When a device advertises a feature report with HID_HP_AUTOTRIGGER,
__hid_haptic_feature_mapping() calls hid_device_io_start(), which releases
hdev->driver_input_lock, and then issues HID_REQ_GET_REPORT via
hid_hw_request().

That lets both concurrent incoming reports and the GET_REPORT reply enter
hdrv->raw_event() prematurely, violating the HID probe contract.  In drivers
that rely on that contract, such as hid-elan where drvdata->input is NULL
until elan_input_configured(), elan_raw_event() -> elan_usb_report_input()
will hit a NULL pointer dereference.

Fetching the feature report with hid_hw_raw_request() and
hid_report_raw_event() (matching mt_get_feature() in hid-multitouch.c)
instead of hid_device_io_start() would avoid releasing driver_input_lock.

[ ... ]

> @@ -2409,21 +2424,44 @@ int hidinput_connect(struct hid_device *hid, unsi=
gned int connect_mask)
> =20
>  	hidinput_change_resolution_multipliers(hid);
> =20
> +	/*
> +	 * If the driver manages haptic, honor its choice and do not register
> +	 * any FF device ourselves.
> +	 */
> +	driver_ff =3D hid_haptic_connected_to_input(hid, NULL) ||
> +		    !(connect_mask & HID_CONNECT_FF);
> +	haptic_ff =3D !driver_ff && hid_haptic_input_configured(hid, NULL) > 0;
> +
>  	list_for_each_entry_safe(hidinput, next, &hid->inputs, list) {
> +		bool first =3D list_is_first(&hidinput->list, &hid->inputs);
> +
>  		if (drv->input_configured &&
>  		    drv->input_configured(hid, hidinput))
>  			goto out_unwind;
> =20
> +		if (!driver_ff) {
> +			driver_ff =3D hid_has_ff_input(hid);
> +			if (driver_ff && haptic_ff) {
> +				hid_info(hid, "prefer driver's FF over haptic\n");
> +				haptic_ff =3D false;
> +			}
> +		}
> +
>  		if (!hidinput_has_been_populated(hidinput)) {
>  			/* no need to register an input device not populated */
>  			hidinput_cleanup_hidinput(hid, hidinput);
>  			continue;
>  		}
> =20
> -		if (list_is_first(&hidinput->list, &hid->inputs) &&
> -		    (connect_mask & HID_CONNECT_FF) && hid->ff_init &&
> -		    !hid_has_ff_input(hid))
> -			hid->ff_init(hid);
> +		if (first && !driver_ff && hid->ff_init)
> +			driver_ff =3D !hid->ff_init(hid);
> +
> +		if (haptic_ff && driver_ff) {
> +			hid_info(hid, "prefer PIDFF over haptic\n");
> +			haptic_ff =3D false;
> +		} else if (haptic_ff) {
> +			haptic_ff =3D hid_haptic_input_configured(hid, hidinput) > 0;
> +		}

[Severity: Medium]
Does checking HID_CONNECT_FF only after report_features() still trigger
hid-haptic loading, reprobing, and GET_REPORT I/O for drivers that opt out
of core FF?

report_features() calls hid_haptic_feature_mapping() unconditionally.  If a
device bound to a driver that clears HID_CONNECT_FF (such as hid-lg) has a
HID_UP_HAPTIC feature report and CONFIG_HID_HAPTIC=3Dm is not yet loaded,
__hid_plugin_connect() requests hid-haptic and stores ERR_PTR(-EAGAIN) in
hdev->plugins[HID_PLUGIN_HAPTIC].  Because hidinput_connect() never calls
hid_haptic_disconnect(), __hid_plugin_prune() leaves ERR_PTR(-EAGAIN) in
place and hid_plugin_reprobe_worker() triggers a spurious device_reprobe()
once hid-haptic registers.  The same spurious reprobe happens when
HID_CONNECT_FF is set and driver FF or hid->ff_init() takes precedence.

When hid-haptic is already loaded or built in, __hid_haptic_feature_mapping=
()
also issues unsolicited HID_REQ_GET_REPORT transfers during probe and
hid_haptic_input_mapping() suppresses HID_HP_MANUALTRIGGER, even though
haptic FF will not be registered.

Checking connect_mask & HID_CONNECT_FF before calling
hid_haptic_feature_mapping() in report_features(), and calling
hid_haptic_disconnect() when driver FF or PIDFF wins, would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-hid-haptic=
-kmod-v8-0-5cdd4ade6c42@rong.moe?part=3D7
