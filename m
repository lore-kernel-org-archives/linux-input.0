Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475302;
	b=mHqiESuYcon4JAf9IyDuZcEhmc0oviGZh+8XdhT0oLyNRuQUnfAN4jcnBafSZtsY4A+Y
	 b0B2Z806NHzX2dZNC487b/rAFLKoF3b2ZflshVa/Ck/ne6ZflHsqdv4qlJe7upeTDqgkR
	 nQHdrMEKgYjhQKHvkww2wRVONKAHTfDPoUcA1FghI6C2fzv9kWH6K//Rl4C3KAnjj+tQt
	 y1huq2s+RoFJv8j9b9BYXTxcrs1Hdps5Uk8KbdU8iLmw503UiW2DIYrp+wixyPLWq/KRU
	 MCbhWkOmJ+tSbfTRV/tj2/4ImxbxU5v6jbnQ+D3gMOZS+jmCMvbYNj+YGaIOT/SXMVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s00CWVX0TjHPd9UwUo7wbQ570h7jwDikrWUQqN+zp4Q=;
	b=M9zjtb40ywiDAaVFNmgedNPm6hFYoafrZQjp0FeFtOosMXuvTgnH8gyPLOVR8I86ia7u
	 woOCHPBow9ux5rQP9OUT1r2xmt3r4Zxps5ugY84lohuHD9mNvR4G5YqgtSgdZXZa/mi5A
	 mBYqUzwQtRa2upikriySJYRN0gJNcXwCv0OLOX48ra3GXvVj7ECyQEYHk1q1T9vuwW7+T
	 hakT1iOweq6V80J2JLZeGXW4qtSHy9xz5oJdsD4s4+thCgR67ZMH6b718SJvcKpG3gckJ
	 0HLBMUEojlRYW5TahnQX3bGzG2/q1lATubbCvYnw2RAvHppgd1tQTzwCp/TJQroBW0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlO3GpWX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4234E606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 02:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlO3GpWX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6EBC1F00936;
	Thu, 17 Dec 2026 02:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797475301;
	bh=s00CWVX0TjHPd9UwUo7wbQ570h7jwDikrWUQqN+zp4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LlO3GpWXaAVer8m0fqBFX55fXt1JIhs4jMh+vrhcbxo1HkadXEZ+4sdFLcC5f4Rsq
	 RAk3gxXlIO9NrtO5R9/QJ/jRHGiOwnkUbiULmBUwx+i+cTJrDsXFZG69SIzwrjjKJv
	 ENh9e0LHGtgA5NIk1X9iND/ZTjiY/60GutW8gUstdXbYkCMAUy2eFOUnyycEN2Gn7/
	 Rb3aSROL1OdgIdYix+kF1X6MeCu/fyxqYIsNJPdMzdDkOJFrfUh6BN7aXayzT42teP
	 AaP+UY800eTG6ID0kNjY3LfAB6cN7PNwhLR+DFb2LecdtMBeMkZb+w/mWo/p9pR5wx
	 eNAS3jDfqSGYw==
Message-ID: <sashiko-outbox-274374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] HID: Intel-thc-hid: Intel-thc: Change
 thc_wot_config() to return -EPROBE_DEFER
Reply-To: sashiko-reviews@lists.linux.dev
To: "Even Xu" <even.xu@intel.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261217023610.1419268-2-even.xu@intel.com>
References: <20261217023610.1419268-1-even.xu@intel.com>
 <20261217023610.1419268-2-even.xu@intel.com>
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
Date: Thu, 17 Dec 2026 02:41:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: intel-thc: missing Fixes trailer for commit dcb2ccb93095
--

commit 886a7305d352e57fd07b0a233c72e2a0b0e88a78
Author: Even Xu <even.xu@intel.com>

> HID: Intel-thc-hid: Intel-thc: Change thc_wot_config() to return -EPROBE_=
DEFER
>
> thc_wot_config() currently treats all wake GPIO lookup errors as
> non-fatal. If the GPIO controller is not ready, this causes wake-on-touch
> to remain unavailable even after the controller becomes ready.
>
> Change thc_wot_config() to return an int and propagate -EPROBE_DEFER
> so the caller can retry probing. Keep other errors non-fatal and warn
> that wake-on-touch is unavailable,
>
> Signed-off-by: Even Xu <even.xu@intel.com>

[Severity: Low]
This fixes a bug in wake-on-touch probing where -EPROBE_DEFER from
acpi_dev_gpio_irq_wake_get_by() was swallowed.  Should this include:

  Fixes: dcb2ccb93095 ("HID: Intel-thc-hid: Intel-thc: Add Wake-on-Touch su=
pport")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217023610.1419=
268-1-even.xu@intel.com?part=3D1
