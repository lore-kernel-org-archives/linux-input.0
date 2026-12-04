Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422887;
	b=2CqBu9fdcXiXZC+O75t+bNceOEREeqz6u/bSLDEl+XJvB/HSNNpbIDr8U18wHy3UaSd+
	 0hGvUVIsxwBdxk9m2mDnn0JKlq4XwtXGQw1i0t4YWC+U+1cf+Zw8vqKtBZWe4JVO9zkfE
	 7uB77P2yzBbDWY5wGkZHf/3z6MtwWORRj45bcoTlheYCwarwqi+thCrymb4DuRyP9NB+z
	 4ET4pGezyxquMg99QARsqBH2o6OzK6vG8e3AwP4DxD54y9U4Jp6BVnZghdqrtLY61QC9z
	 2aqlPaxiV9+JXVqxpSrXWro/98xaFKSSLZs82A2XFC8aaRTCcZCwWzbmDsF9v49CDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422887;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OuM6vWjoUBZkByqxDB/seDoqvSWXPtLPOJbkTu5AsC4=;
	b=J85k4fclRhO3kDVqNidgUsDlzpUM3FnQxSOjipSRqJ0w4JCXtAioxx/DNN4x6f39P7rx
	 Av/w6891BRjXbddnYWjk3Otm+nE76wCaUns1IZku5bl5Z5/5VecEe8u2voH+cbQLnWfZP
	 bNLYe7j9UgjR4xkbDsBQE7+XwGB76g3glVNuUXUfFsfyzlW+HGAm3CTqYLmARZ72Qgvm+
	 NZIrVco463nQr7QIV3HqcEPDKilMONIztESFP9cS/oNYFezxhA62MtleSXXrauu1a8Ve5
	 VhUlJDUY5IQzMjN5fNiaagcBg0m3hMLMgk2vdQ+TrsnGZD4MwmwqMIILqsCS0wAaYpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctbjdycl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32250606A688;
	Fri,  4 Dec 2026 22:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctbjdycl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5051F0093B;
	Fri,  4 Dec 2026 22:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422886;
	bh=OuM6vWjoUBZkByqxDB/seDoqvSWXPtLPOJbkTu5AsC4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ctbjdycl5VFbjSzUK+tTf8SCeD7lj3rewgZDq+XZEiFlmXkN4u4H6Qeb6Dkx9dCf6
	 MCkFtX9N//hytZnFvvv3rGHZunLCDSNYiJQV+kfWfUzY3LWnOq6gZ4qpc4m/vKy4fg
	 5tU6hNxvDd4zVKJYPS8P97fPmn6LiVb17NZkw/NJHPFJdFRQKMC/2bVV+HTgF91VF2
	 rBKhQN5/ybrAkc6p07noIqYvnb8ZU1zIp5Q5YbrfOw16yUIFb4N8dbErwcbOliG/zs
	 tz9XZErCNiP9aLKMpv+y4dlXYygL/gLTDsN8Q4MMRADkfPEcDtSZJQ55vH+iNiEjp1
	 ROYQQbgkXhEJA==
Message-ID: <sashiko-outbox-250747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] arm64: dts: qcom: sdm845-google: Group touchscreen
 pins, add mode-switch pin
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Mattiolo" <marco.mattiolo@runbox.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261204-crosshatch_touchscreen-v1-4-9f76ff10eab1@runbox.com>
References: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
 <20261204-crosshatch_touchscreen-v1-4-9f76ff10eab1@runbox.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:21:26 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: commit message omits adding st,stmfts5
  touchscreen on blueline
--

commit d14c0ae894c19e8982350b2d1047223567d0ff49
Author: Marco Mattiolo <marco.mattiolo@runbox.com>

> arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch =
pin
>
> Pixel 3 and Pixel 3 XL use different touchscreen controllers on the same
> pins: reset on gpio99, interrupt on gpio125, and the AP/SLPI I2C bus
> switch on gpio136. Move the reset and interrupt pin configuration into a
> single touchscreen-default-state, add the switch pin to it, and use the
> grouped state on blueline.
>
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>

[Severity: Medium]
Should the commit message mention that this patch adds and enables the
st,stmfts5 touchscreen@49 node on blueline, or should that enablement be
split into a separate commit?

Before this change, &i2c2 in sdm845-google-blueline.dts only had a
placeholder comment and no touchscreen node.  Saying "use the grouped
state on blueline" reads as updating an existing node's pinctrl state,
whereas the diff adds the full touchscreen device.

Bundling hardware enablement into a pinctrl reorganization commit can
mislead reviewers and complicate bisection if touchscreen probing or
&i2c2 regresses on blueline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-crosshatch=
_touchscreen-v1-0-9f76ff10eab1@runbox.com?part=3D4
