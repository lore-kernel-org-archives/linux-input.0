Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475317;
	b=17ZQT6JlV7vQy70/KlEur0KfblfeTD59XVjQ2ayhw2YNeTkIzE5kUib9f1eVfaUNGa1H
	 HQknDn6luHykk2Yo/aIXcIc5Zb+dJrrLGY1kRXid36+Cd8GvxIdU/xfpkIJFVkn9a7b6s
	 A8N7CwNRmS8N7o7/Xs+e3Nj+0mTHJj1KifA1Qv3yHAOxUr2c0C+T1sd3YHEUJeH9a1SbR
	 rvRUr6aHNyEBkuxVx45TYHpbdx0PqB3XixTJvCwreKmc8J5bDQaxT2d1TGYoDGFCYNLfl
	 l9RoeWKeOyY/lYsRXHCvphv2oIbzLqvjv3v/bT01PgyZ36AM2q6sEDNO6GOx6qDibpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ujx8toToUO38zagYqW1gQyAC12/9yNVwE291S7P2/A8=;
	b=e1HrVePZeOMVp7Mu9P1mQIC2sGiXyS+QjWwoIdNbZRHcfQrY8Ap4AL0724C+bY56TXQM
	 +i8frphTLtkp11Wi2g6CCkGluQeZqKl2ev4ZMrFcmjqzzZ5ZONuFz5BSXA9BttuC7Zvcc
	 jnytCZR0GKMl2hosJ/2DpdMfYEeI9Tp7wv7KpJna8OxJIrfF84ZycQFQluLG8Qf4Bd8Xn
	 YoBXo9/shW9v4cAD5AHkf66BH6Up3ejhV10MNbZn+6lhFyk0kQjDeuiQ0NsAke4nyUwkf
	 3Jr7LCO6RvR5UFCnbKRhKy1t4dVHv+YFNoWTbiGNnRC8XQWQtG+l/nkae8gUgS06Q6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ve6ypJ3s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59002606A31F
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 16:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ve6ypJ3s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5491F000D9;
	Mon, 28 Dec 2026 16:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798475316;
	bh=Ujx8toToUO38zagYqW1gQyAC12/9yNVwE291S7P2/A8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ve6ypJ3sdZCwZuBWBHif/YJ9HhpnWSK8+rDmdZs1a4iqdiUaPnBWoDxoybygrEAt/
	 wDpZOjkJrPtcKChemiKK0rjtNojxt0j6Jkd3NbxnGzppBszmk5FUH5jDR7canWRrhA
	 WnZfMBUePcYTtjMhcSTCjrKTN2Ywa0OtT7xTlzBr1d/FxDf5YnWwxOWkA+ATs6uXXe
	 qRdzygzxILxl9WkAdm0dEmXHmXeny1k6XjogAPIS1VGfKKBOcwbWvzA4LpuxndcJu9
	 uAKuXb2ZsyC5+8b/VVBkTHzX5GqpqBY3OYoVUsBQSnvAF24a6pUx6ATEV4rdkEcQGb
	 PajfljaJN97Xg==
Message-ID: <sashiko-outbox-290616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2] HID: asus: Skip conflicting vendor reports on
 I2C LampArray keyboards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Feng" <steven@joint-cloud.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <tencent_73FF05681E205E4E2A79CB3AEDA3F0E71309@qq.com>
References: <tencent_73FF05681E205E4E2A79CB3AEDA3F0E71309@qq.com>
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
Date: Mon, 28 Dec 2026 16:28:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: asus: missing Signed-off-by trailer in commit message
--

commit 9b89ac25c9809038005dc2efad39c51af20f3ee8
Author: Steven Feng <steven@joint-cloud.com>

> HID: asus: Skip conflicting vendor reports on I2C LampArray keyboards
>
> The I2C 0b05:19b6 entry enables Fn lock on the ASUS FA608FM, but
> its ITE51368 descriptor has no report 0x5a. The input_configured
> callback can therefore queue a SET_REPORT for an absent feature
> during probe. Checking the report number alone would still accept
> a matching input, output or LampArray feature report.
>
> On I2C N-Key keyboards with a LampArray, check the feature report
> table for vendor requests and exclude the LampArray application.
> Disable Fn lock before hid_hw_start() if its feature is unavailable.
> Keep the existing lookup on other devices.
>
> Leave lighting ownership with firmware or userspace. On the FA608FM
> the same WMI request for red left the lamp blue under host control
> and turned it red after autonomous mode was restored.
>
> Fixes: 9dc6fdaaa730 ("HID: asus: add i2c entry for FA808UM and other TUFs=
")

[Severity: High]
This patch is missing a Signed-off-by trailer, which is required to
certify the Developer Certificate of Origin before it can be accepted.
Should this include:

  Signed-off-by: Steven Feng <steven@joint-cloud.com>

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_73FF05681E2=
05E4E2A79CB3AEDA3F0E71309@qq.com?part=3D1
