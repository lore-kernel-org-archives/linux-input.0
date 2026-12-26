Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290855;
	b=yNLU4hOnyQK0woSwSSGHgaaDzy5QJ0Ob/1ToHpYlirGcV5AlWDFcsJLCGIY0SUcWu4D2
	 6EyKDgr4osRdBaEivcWEczbvCVbDzCmoev8h0cCCLOd+rvlYOHaCLDZ+pQLGTEFwjn4Q1
	 VKwQx4w3uisjAdTtVcxSGpVQRUau7kQM4nSn/ZiXpQAToLq2ug2iheemhA8g7Tw0z/X1O
	 h4zJ11nomAR1bHwMwek3AB7hrdIVpeQdGDh4vhAWKmDNNqzM/xCdag2fS/a6k1pDjMu0w
	 cpzY5cb4+57RkQGhqkl0fE1XejIKpNt1/d5US/MjtO0tmgEulJ2Ege/PgitvQUt9nrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290855;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1oa/uxx10Xu2lOCcBkitMffmrUUV5ez4h9LIxBMKo2k=;
	b=0hDj1/k+RGMqGlb2lbh+i020SQguEICDJcHPZ+kptsTs1HkvnkAddh1Xf2eaZQ9Nm1bb
	 PEpUuW2u9UkjeBUofS7iE13O4tc0HLyncjwBlhWwCAlRgTRczNvdOLebRhgAiUONuzu0I
	 Xy4qT4QCHHFIHwJr/+gJRI0AbfdRZLmTjR8j2f2+wsOEi/f7VIej8cnn45DsXg5RfQJZ6
	 F8/oSrEtWnUx7LOWcStJ/OGpS51+0Ly+7rqlzLogSu9c2jFnqGLQN2nSfzLvjFM0DJFJZ
	 2EZxYtkOdzdzNV/PeHIa/LfLOMJl1ljMS9EUrcDsh5yMPqGFTznB2eR+eSjOUxlFqEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQYANIdG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DF8606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 13:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQYANIdG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367C91F000D9;
	Sat, 26 Dec 2026 13:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798290855;
	bh=1oa/uxx10Xu2lOCcBkitMffmrUUV5ez4h9LIxBMKo2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EQYANIdGzEGFYutxFoBhT1DTkI3FlMaclhwmGwKez2b7lmHGlTSpuMsxMZt8FmGXT
	 8B9OU7T3NdDfd0JZYicsH6sny/nuYEWiCWciTxkTtfAHBErleRJaZrAsZfbWoj8XJy
	 sVYeKzrpUicIVmPuXgOuxs5VuQs1IblJsfWMyIb8paz8BTT2km/9GJAZfyYfb+rrjw
	 8l2/7f0EORbzuNr5K8Bv0BEnK6Ihm6J593E6JVjug9zjhbAISJ4hPaSCRNmdyMLn8t
	 jS0FnsxA44heSAuklYYEnv0CGHoOC3S0CF86y8DQzybOW6fFyVtQZwROhdwYqB6DA1
	 ZwWoIkdMfKFzw==
Message-ID: <sashiko-outbox-288956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] platform/x86: touchscreen_dmi: Add info for the Chuwi
 Hi8 (CWI513) with ICN8505
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Firth" <jasper.m.f@hotmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <SYYP282MB17434BFA758F388A047F3997DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
References: <SYYP282MB17434BFA758F388A047F3997DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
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
Date: Sat, 26 Dec 2026 13:14:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] platform/x86: commit message contradicts icn8505_probe()
  firmware loading
--

commit b5df884eb6c8aba59544302bbf6772024b2fcc02
Author: Jasper Firth <jasper.m.f@hotmail.com>

platform/x86: touchscreen_dmi: Add info for the Chuwi Hi8 (CWI513) with ICN=
8505

This commit adds an EFI embedded firmware descriptor and DMI match entry for
the Chuwi Hi8 (CWI513) with a ChipOne ICN8505 touchscreen.

> The touchscreen works after boot, because the UEFI has loaded its
> firmware by then. Suspend puts the controller in hibernate mode and it
> loses that firmware, so chipone_icn8505 has to upload it again on
> resume. It asks for chipone/icn8505-HAMP0001.fw, which is not in
> linux-firmware, and the touchscreen stays dead until the next reboot.

[Severity: Low]
Is this description of the pre-patch behavior accurate?

icn8505_probe() calls icn8505_upload_fw() before registering the input
device, and icn8505_upload_fw() calls firmware_request_platform() and
returns on error before checking whether the controller is already
running UEFI-loaded firmware:

drivers/input/touchscreen/chipone_icn8505.c:icn8505_upload_fw() {
	...
	error =3D firmware_request_platform(&fw, icn8505->firmware_name, dev);
	if (error) {
		dev_err(dev, "Firmware request error %d\n", error);
		return error;
	}

	/* Check if the controller is not already up and running */
	if (icn8505_read_reg_silent(icn8505, 0x000a) =3D=3D 0x85)
		goto success;
	...
}

Since i2c-hid-acpi also blacklists CHPN0001 in i2c_hid_acpi_blacklist,
a missing firmware file causes icn8505_probe() to fail at boot rather
than only after suspend/resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SYYP282MB17434BFA75=
8F388A047F3997DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM?part=3D1
