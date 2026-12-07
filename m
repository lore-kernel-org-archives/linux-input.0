Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628230;
	b=atWJ9UWfPbELJ5cQWmdVHveu8502G3b8NPZ/pzKS09qk5pyYrf9Y0onNIbUR7tD2FHJf
	 xieqMwZ4p341MsZKy/8tTWodmChQID399oTUdhMQMgxFqZFAExu44KjuYKvXKLtXczYXn
	 MhFUqSWXGSm60JxS64D5pvJ3aiuR4OWgayvJezMOfBpeV5XL3XOyihmaUSjhi6K0gMiDM
	 ex9rAfBw+0x5j6wavZQOuKZ0UaezAM4Sqnc4tJp314VdNLraNehOEKbrrHLRdYUKk4oea
	 EXw3ihso7XZFvhYjk4BXh/lqIbJ5LLLNMJTMTN/caYxM2W1HDNf5rcZbBeg1PYuOb7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MecSaNS2HU/cJZRNhb9f1zK2jjcmSuqHfeUQrWHldzc=;
	b=BIcoCj/velUZRjfzecRWPlwypBA5v3sE2hdtIEn6KD/mRzo8SLMUfIHWzVBspoYWaZOj
	 5KeM1efbZdkGDzmtv4OkrHiGJQj5e9+1s009RvbCawovMW41nO9FkPh+sZqQBqziv5JbJ
	 4zN1JtW0HD0f9WC3+pS3s9fDxyLV6kYNpY7eLROeUp2khtpV6axbiE9UpWkeEMh40b1ds
	 XiFXUe0Cu4fwdFtsk38UroYfnAs9yP4AijYtgMB8aVhuTN9qCDEzdShINOxQC6wndRXoG
	 qO7LkJ6erRDHeN4axS990ch20amk4lnrIjOTJ4Cone7JStdqjZwBRBULloIjoBdE32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bFwIos/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718BB606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 07:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFwIos/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38DF1F0093B;
	Mon,  7 Dec 2026 07:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628230;
	bh=MecSaNS2HU/cJZRNhb9f1zK2jjcmSuqHfeUQrWHldzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bFwIos/+eu2lxy/qsLFXw+BAw4qynrac9sA8U84i4DbKtu4WYfODG1KGIucvUnrNH
	 7sHScdI77W34nJ1ZVSwRUj49mx7RZzJIQa5a4QOZm3mYfehRaZuiRBPBFIzo2FkP2U
	 S5iRofu2OLU5i2aTcJuFcwRDEOEINUxPu/oTqy0rOWwWTPBNsiq/YUORKCproKgNnc
	 JyV8Tc+4sr7Vm9nOU5N+XrIUC4ShMVuCz3Tb45knlboT0fpMh0NccXwt3csUPiAIen
	 XNzQgUY2jNVxDHdDFI2vJPCG2vtUdUsQpWDeDe7zjZtTgpltRQnbqV34ADTDIN3YUE
	 +CPHP5y3Zq5Kg==
Message-ID: <sashiko-outbox-253484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: atkbd - skip deactivate for HONOR XWC-P's
 internal keyboard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-honor-v1-1-bec5533ede5d@linux.dev>
References: <20261207-honor-v1-1-bec5533ede5d@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:23:49 +0000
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
- [Low] Input: atkbd: commit message and comment disagree on HONOR XWC-P
  model name
--

commit b22929336e19146d3f2a722676539240f5000161
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

Input: atkbd - skip deactivate for HONOR XWC-P's internal keyboard

This commit adds a DMI quirk entry to skip atkbd_deactivate() on the
HONOR XWC-P laptop.

> diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkb=
d.c
> index 019cfa8553f91..9e77abcf6031b 100644
> --- a/drivers/input/keyboard/atkbd.c
> +++ b/drivers/input/keyboard/atkbd.c
> @@ -1919,6 +1919,14 @@ static const struct dmi_system_id atkbd_dmi_quirk_=
table[] __initconst =3D {
>  		},
>  		.callback =3D atkbd_deactivate_fixup,
>  	},
> +	{
> +		/* HONOR MagicBook Pro 16 2026 */
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "XWC-P"),
> +		},
> +		.callback =3D atkbd_deactivate_fixup,
> +	},

[Severity: Low]
The commit message refers to HONOR XWC-P as "HONOR MagicBook 16 2026",
while this comment labels it "HONOR MagicBook Pro 16 2026".  Should the
commit message and comment be aligned to the accurate model name?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-honor-v1-1=
-bec5533ede5d@linux.dev?part=3D1
