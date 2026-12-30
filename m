Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660376;
	b=jE8PmoTTWH21bdElVECbThQ9F6PR+DtFGxTBzDgm7cgXXckRhM7J4QTjoZCVm6lv3h6h
	 HhqHRUjeviqKPaKr1E/0EAEyKNNLDnQbCY0loxhoF/59TCm2oh4B6R+ut4dZ7suQoLZTu
	 ChAouAhL9c5IWmQ+e0cirkxwBbcU2JkBco25kTpxbXb7aivMznfiUchhYlvqjt+N0wBhQ
	 Z7QChjEtEydXeKFtN56C1H9qWRYRSANqQOxCgDQJCSS2BBWvBQIW9/yOkh5WNOcDNLmsP
	 iQinqCmeju5ulmH1yPT4YTxyismdEHMKp2FSz7jgTozSYmdwWiQfggQ6ptFPMj90kJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EZVQxaAjg8N117OYmdx+bs5PYMtny3ooBbiY/jMfZFg=;
	b=XhxkVta8qTYHyv+XOlccUbkqxggtG/kcykpkvatDYMsb0cTkVruvBRVaBrnKLJmXbXyj
	 V6ssJP91ovCpr2o3EQckJX+Cd+y6rGjV/hdnM6XHw+VT3lYrMpiA2z/7RlLNze1dyUR3+
	 q995sNz1Nt0l9pmsvm11RTDC/WcVzDzHUahl1nWX1Y6mhLAe/7Evy6FYLoM/5MKtll90o
	 DUd7Npzg6nV+TTHoY4+dv1wU8DuHovoh3iP9OyVxDyv2qSdHlzz+bm3TKGHqMClcimhrI
	 e7HS4XKaP/Qn7nQUpsMaxPT/glsMUlSwvHV6eTCufiAY8zMVWGjkFV9JKGzc8r3PrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb3BuFfb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8F0606A683;
	Wed, 30 Dec 2026 19:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb3BuFfb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211371F000DA;
	Wed, 30 Dec 2026 19:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660376;
	bh=EZVQxaAjg8N117OYmdx+bs5PYMtny3ooBbiY/jMfZFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pb3BuFfbzcfnAHcdtx27AkcYqTt8RyqV/SRSAWDGeD4dDST+3LPLPIJp4Ij7ERngJ
	 SOi4oRk99Q4EdVrCzwMQT0aIoRrRZge1gbk8wg1S0SsAcfC4rMpgzRzOqsynZ8RUFW
	 BpJv0cmys4yFijz197+sq1t1Xu7rvml7Y/yTo6v8CC7JGp++JM9HtEaOMgtYVhp+F7
	 er5yRdQ5MgI+g3+OxNuAl4SZEAS54Ah2EQOnpAviSJq9dyV0MzMrB0p/HqPOvfszHA
	 bQOEd5mBqDSi6PX3QICbbBapuKC/0dYF4q20NmDlbanyP5DTz9kCo8VJ+giPd8E30j
	 ttcFzD1m7/wGQ==
Message-ID: <sashiko-outbox-293258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] hwmon: (acer-aspire14-ec) Add platform profile
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Jimmy" <duhxu0@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261230194217.26073-1-duhxu0@gmail.com>
References: <20261230194217.26073-1-duhxu0@gmail.com>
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
Date: Wed, 30 Dec 2026 19:52:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: acer-aspire14-ec: modular platform_profile breaks
  acpi=3Doff fallback
--

commit 3c3e4b6e47b21503f506547148d6edbd9eac4a34
Author: Ethan Jimmy <duhxu0@gmail.com>

hwmon: (acer-aspire14-ec) Add platform profile support

This commit adds platform profile support to the acer-aspire14-ec driver,
sharing the HID feature report exchange with fan RPM reads under the hwmon
lock and guarding registration with IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE)
and !acpi_disabled.

> diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire=
14-ec.c
> index 58a60f1c6d4d9..84b66426aa105 100644
> --- a/drivers/hwmon/acer-aspire14-ec.c
> +++ b/drivers/hwmon/acer-aspire14-ec.c

[ ... ]

> @@ -187,15 +303,37 @@ static int acer_aspire14_probe(struct hid_device *h=
dev,

[ ... ]

> +#if IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE)
> +	/*
> +	 * The platform profile core is not initialized when ACPI is disabled
> +	 * at boot; registering would touch the missing ACPI kobject. Skip it
> +	 * and keep the fan sensor working.
> +	 */
> +	if (!acpi_disabled) {
> +		data->ppdev =3D
> +			platform_profile_register(&hdev->dev,
> +						  "acer-aspire14-ec",
> +						  data,
> +						  &acer_aspire14_profile_ops);

[Severity: Medium]
Does the acpi_disabled fallback work when CONFIG_ACPI_PLATFORM_PROFILE is
built as a module?

ACPI_PLATFORM_PROFILE is tristate, so selecting it from a modular
SENSORS_ACER_ASPIRE14_EC builds platform_profile.ko when nothing built-in
selects it.  Calling platform_profile_register() and
platform_profile_remove() directly gives acer-aspire14-ec.ko a hard symbol
dependency on platform_profile.ko.

When booted with acpi=3Doff, platform_profile_init() returns -EOPNOTSUPP, so
platform_profile.ko fails to load and acer-aspire14-ec.ko fails before
acer_aspire14_probe() can run, leaving the fan sensor and keyboard driver
unloaded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230194217.2607=
3-1-duhxu0@gmail.com?part=3D1
