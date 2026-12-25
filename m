Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167108;
	b=oa5ClvB0UfvDc5TdDOM1IMtcJwwkYiIf/nnijMXr0XcDINbwZ3gPWJIdQPjYZt2VnV0M
	 xKOYGwexmiVlaG9zdoPvSFEyTw7f/fP5XQE3GWyJeyH1/sTzzG8mm9UP68qmJaA+eAGlM
	 huyEzyyFeWk/Z8GjCy4MKX7XKev6oNzfibPLI/gWwDrEdHZ0ApOj4KK+P9+mBUP7bfuF4
	 N7rynkVkwEVQt7jpIUNJTHJ7VAgnioBpIAoZ8UjOVlhD5w6HNPpmFrdAFHrpRehAY+7a3
	 PHi1mzMrlqMpWRc6f1j3jfItM6imZgwOzwVWfIZmlI8No/5w5eB7EAcAUaRLb3VeBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qT5uNPENGVTyC+ZJTK8Vg69X6SPejCg0NUmqve4VWxc=;
	b=zpAdSRNdZMQQMCyOKkfLZ/ad2wxNXX6E1S+7gwqM+buMgj69qyRD7KxzEemxKXidFgNx
	 UVsUXbl63zD/whBaeLxQ5I//bzQILSv93GOhFlVKMtth0uw+y66m8I/GTDxBDQ5SNMCPR
	 Y2QrgVXEKe37fPIRWnrMqQU4juKEPUpgNYsw7tSqU0XK2E2mrsoEbvxQ7NhAYxII/e6rW
	 yMeR88pgywGZ8WbmepfHP9TT0bP+EWa6F67aB+q+tdq8rR04woEFt5GrJPyE+QScqitBD
	 75rUbu1GOxRQbQgoLQMhTuGP/kWKqYdFGe54PkXeYHcvP21USf4M9ET1rLNV3m5TsGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APFgKOue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C2E606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 02:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APFgKOue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C41E1F000D9;
	Fri, 25 Dec 2026 02:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798167107;
	bh=qT5uNPENGVTyC+ZJTK8Vg69X6SPejCg0NUmqve4VWxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=APFgKOueM5dNxy0ikLRJrPf8DzWhdv0sD24hYZGNd6lCRY3XMQz8MZ0JAIxnZzNaj
	 +e7YVmEVP86V5O8Ob//Vo/RLSBFH1MQwJH19o//L1+tLyiczKQZZqQ+PaQ2mZ5hqRB
	 wOKJwl4QCWhYdd38W36HmjG5P4G2YIpSgJSZsPGyYEXJpowtNZD3NNfUCLBlJsNDl9
	 324ePeacElpMLsXvb1BOB2vYNmZicJX7ATg2TS8+vdvKDBB3xy8NWotTofdZ3mMU6+
	 uaWXDi11taeoVoICevu5TUSiSn8NxDO1c5R/nt2ZL4cLFZE1IGaS7azLMnPGu2S1HR
	 r8BZpiseSwfXQ==
Message-ID: <sashiko-outbox-287857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III
 Wireless
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmet Eray Karadag" <eraykrdg1@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261225023726.105514-2-eraykrdg1@gmail.com>
References: <20261225023726.105514-2-eraykrdg1@gmail.com>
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
Date: Fri, 25 Dec 2026 02:51:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: hp: stale drvdata->muted across disconnect and
  suspend/resume
--

commit e53fb3d15c6569b1c4d90c1c2de08ba9cb59bfd5
Author: Ahmet Eray Karadag <eraykrdg1@gmail.com>

HID: hp: Report mic mute button on HyperX Cloud III Wireless

This commit handles the vendor-defined mute report from HyperX Cloud III
Wireless headsets and emits KEY_MICMUTE when the reported mute state change=
s.

> diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
> index 723e4bbf9f299..a99c015334ae4 100644
> --- a/drivers/hid/hid-hp.c
> +++ b/drivers/hid/hid-hp.c

[ ... ]

> @@ -264,6 +268,23 @@ hp_headset_parse_connected_event(struct hp_headset_d=
evice *drvdata, u8 *data)
>  		schedule_work(&drvdata->battery_work);
>  }
> =20
> +static void
> +hp_headset_parse_mute_event(struct hp_headset_device *drvdata, u8 *data)
> +{
> +	bool muted =3D data[2];
> +
> +	if (!(drvdata->hdev->claimed & HID_CLAIMED_INPUT) || !drvdata->input)
> +		return;
> +	if (muted =3D=3D drvdata->muted)
> +		return;
> +
> +	drvdata->muted =3D muted;
> +	input_report_key(drvdata->input, KEY_MICMUTE, 1);
> +	input_sync(drvdata->input);
> +	input_report_key(drvdata->input, KEY_MICMUTE, 0);
> +	input_sync(drvdata->input);
> +}

[Severity: Medium]
Can drvdata->muted go stale if the headset powers off while the host is
suspended?

During suspend, usbhid hid_suspend() stops interrupt IN URBs via
hid_cease_io(), so an unsolicited HYPERX_RESP_MUTE unmute report is lost.
After resume, hp_headset_parse_connected_event() learns of the disconnect f=
rom
polled HYPERX_CMD_GET_CONNECTED, but never reconciles drvdata->muted.

Because drvdata->muted stays true, userspace remains muted after the headset
powers back on unmuted, and the next hardware mute press is silently dropped
when muted =3D=3D drvdata->muted.  Should hp_headset_parse_connected_event(=
) clear
drvdata->muted and emit KEY_MICMUTE when disconnecting while muted?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225023726.1055=
14-2-eraykrdg1@gmail.com?part=3D1
