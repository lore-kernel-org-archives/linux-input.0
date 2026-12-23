Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987113;
	b=k96thzNF28jaVbCVknrZuk5y//jSTWeRI7VbtjF4qLTbmZ+TdnKKigA9rXdvOwY0KJh3
	 FycqJcg5/Egsz3yXjL5GB3p5cqxzGcJeKzeZITBVO4ratnRUo2mqXoOULLYZxxErqXoC9
	 B3Ai8++51SoNFZ6tudeAOF0ecfDSQMIzUhMMrIHWLBxyedyWLqQgPJAtZeyfWEkYrVjRS
	 Nx2hDEXgQRRBpoeW1xVOMA1AkHNY1CqLGxmIiSyMgfulk8nJPlsnp2ZX7mXIAjdTxrSpi
	 4z8vripvl8tmD8d7JLmSQ3g1Mq266UofuWW7gysYZPgEFWszA7iiKwCUeoK2OofbKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987113;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dao2+4VjNopTjgPychU/AHD8CuHjlnuHeF9t6pfuR3c=;
	b=KRgdZzExGGb4croMIOOQdFtThMqjcO36u/p6jpmJlqWIz9o2EDP/Dlz9487Pi9PzRhhf
	 FKKMn1Pfp82yTwA1icDq9pLR4i4Rm5Hak84CamUn4nMbARy+AcFZsUSa8SOantlgNDK+a
	 JxkcAiCrK1UecXvyA3woVnUuRIvqHTr3ZPZO6DhaMoY7mQaHq50sTbrDZwy5cYAtb/Djr
	 eeVB0LfzxVsMTAWvKloCWkHfxr/861841CU9obUSQ+fOJaHULsFV7dfMKbxuUAFUKbgdL
	 4ofWI6aUF66wzLbCs7iWt2PrVQvL80fSl4COZlwa2itybJyUsXCE2dRVKWK23VbnMOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQDRXhrf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E3A606A336
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 00:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQDRXhrf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36FA1F000D9;
	Wed, 23 Dec 2026 00:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797987113;
	bh=dao2+4VjNopTjgPychU/AHD8CuHjlnuHeF9t6pfuR3c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JQDRXhrfHiOViDgIQO7zfmZKGZgRU47DPawg7EAtEvpVMSoCPajOFhpU27g8jKnSS
	 RGzeeVsNS6+fH6pWTFqenXKTgojvwEvcAYLudnxgxU4Vz379wWGoTn/AKaJ0Af2yXD
	 navw9JDXhJN4OvZUJGOXbtuzM0zmr24QW1EcH+0XXv+ezyzS1cmGOi1zLHmW6JTIJO
	 lmKBIT6BFvnqpESYNdmmjAwYbu4RLW265AAatnwBw0qWU5dtmo+6+ozdNavjVjrxKd
	 1Qa4PyNFEsVMHos4PciKSHOys4CQy/bRUXuo90U3n/H0xoCqcSDlxhflSBQ0OTSSN2
	 ZRur32qCoBw5w==
Message-ID: <sashiko-outbox-285221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] HID: input: assign 'Stylus' suffix for
 HID_DG_DIGITIZER application
Reply-To: sashiko-reviews@lists.linux.dev
To: "Iheb Eddine BADRANI" <ihebeddine@badrani.xyz>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261223004231.74857-2-ihebeddine@badrani.xyz>
References: <20261223004231.74857-1-ihebeddine@badrani.xyz>
 <20261223004231.74857-2-ihebeddine@badrani.xyz>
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
Date: Wed, 23 Dec 2026 00:51:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hid: ambiguous Stylus suffix for HID_DG_DIGITIZER in
  hidinput_allocate()
--

commit 936d6ebd48c37ec9b65c78cd47d220d102deee48
Author: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>

HID: input: assign 'Stylus' suffix for HID_DG_DIGITIZER application

This commit adds HID_DG_DIGITIZER to the HID_DG_PEN case in
hidinput_allocate() so multi-application devices using
HID_QUIRK_INPUT_PER_APP append the "Stylus" suffix to HID_DG_DIGITIZER
input devices.

> diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
> index 20d4cd8a66208..36b524a41c6e5 100644
> --- a/drivers/hid/hid-input.c
> +++ b/drivers/hid/hid-input.c
> @@ -2088,6 +2088,7 @@ static struct hid_input *hidinput_allocate(struct h=
id_device *hid,
>  		case HID_GD_MOUSE:
>  			suffix =3D "Mouse";
>  			break;
> +		case HID_DG_DIGITIZER:
>  		case HID_DG_PEN:
>  			/*
>  			 * yes, there is an issue here:

[Severity: Low]
Should HID_DG_DIGITIZER use the spec-defined "Digitizer" suffix instead of
sharing "Stylus" with HID_DG_PEN?

Mapping both HID_DG_DIGITIZER and HID_DG_PEN to "Stylus" causes evdev name
collisions on devices that expose both, and mislabels non-stylus digitizer
collections (such as puck or finger).  As the adjacent comment notes, evdev
device names are userspace ABI and cannot easily be changed once merged.

The commit message also claims udev, libinput, and hid-input match pen
nodes on "* Stylus".  In practice, udev and the HID selftests match via
BTN_STYLUS (see mt_input_configured() and EVDEV_MATCHES in
tools/testing/selftests/hid/tests/base.py), not a name suffix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223004231.7485=
7-1-ihebeddine@badrani.xyz?part=3D1
