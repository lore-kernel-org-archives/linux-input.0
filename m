Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676928;
	b=dqfxxYDknqAXe3zRJOvci/XReZ+cZTKNBvrxBmZD0xzddc5bnJA8PVHANBYzCyhQCEXL
	 /5xBr86qT8vKi7NDMdbaNWTMalYkcpb7o3is6+PSomM1u5ktYMfj1KFP7s+W7FZw+mQVz
	 6PmhcNd6zwr0GNK3VueVGBNTKdm+ErxYNUu18++n7LwZxPpJGr5K9fZ1eRMTtAT8ZHdVp
	 l6ufpY84Ef+7J2wg4ZhvCAwRmkg+GG4WFqPg/su8qKUF702eq1R8KYYQuZ+dKnxZYGqZH
	 WK5jHBT60kat/OIAxvuATUrp5/JVkPHCZLbOJGCXAWvtccXCZLMWeZkcR69SQgagewA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=re7V6Qf/UwzhAgU6OdmBhSsXJ1LrVXTSFPElLjDcU14=;
	b=oLPJCiToG1GGi/MEX5ArKcmKJR0ZejFsSNJIR9W9QopHaxkhie7ZuRNfDOlPvC7r3Aoo
	 +sdSmchLuXHMYGYHxeQp6NmbUmlYPOuIwzZ1pQetUD3XZOCJNM3Nt/kWJ24gfpHer5Llq
	 ToJx6ojlXohxiIxBIs+Db1Hj4wWpgSWRx5HYhr15FrWXBEwG/ZyVmJm2cvgpo1VTew+Ym
	 ySEZWapecwE/DEx/HbCVw3LAZFBKo88M0llWSAcIntnvVByjiiIodH9hjyeMxfB8cfl0C
	 75G6/BrN8NJq5ZV7vpoiMn3jahN7s5wwZstvm8kklLSNAiGUW10CFG4pFknCAloT0Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gk0Je+fa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B814606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 10:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gk0Je+fa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B13331F000D9;
	Sat, 19 Dec 2026 10:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676927;
	bh=re7V6Qf/UwzhAgU6OdmBhSsXJ1LrVXTSFPElLjDcU14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gk0Je+faoW2HqMmXV1PUQ6Ag9rAMqDIBx9p1FmpbGBMtGjXcWSlgVZkhQd1qmITkH
	 YmGhxkM4tqxcVaF+EhSQdgjuuxRBpr9mL/RVXW6+XvnQvcIqFE3JSOK/xHUfo5jv9j
	 XwmTRR70ueQUyS4BthR7Wiwv0BUynrgbdTYKOz/i1pybvJak/z3m0NcDtmHlEQv/7z
	 GqBOYYM9y5kOa4sHpG03IPW1mO6IfisW8pCmK+rhJk5YjFpCTRRlnv5jv8/54TxvA0
	 RVIuYWF+Hp7R+U+pLIlxkPVfD4qKC0JmHzHZn2e391o/9V0IvfYPK9/k9mHsUyYmKa
	 xd4qCMr87y3Bw==
Message-ID: <sashiko-outbox-279349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: ite: Add support for Acer Predator PHN16-73
 keyboard
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S3V0bHVrIEthxJ9hbiBUw7xya2F5?= <qaghan@proton.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261219-phn16-73-hid-ite-v1-1-0937b89e834a@proton.me>
References: <20261219-phn16-73-hid-ite-v1-1-0937b89e834a@proton.me>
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
Date: Sat, 19 Dec 2026 10:42:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: ite: missing ACPI_PLATFORM_PROFILE Kconfig constraint
  for HID_ITE=3Dy
--

commit 2fd3738f52be8c9d75637be8aaf8129fc1e89b40
Author: Kutluk Ka=C4=9Fan T=C3=BCrkay <qaghan@proton.me>

HID: ite: Add support for Acer Predator PHN16-73 keyboard

This commit adds the Acer Predator PHN16-73 I2C-HID keyboard controller
to hid-ite and schedules a work item to cycle the platform profile when
the performance mode button is pressed.

> diff --git a/drivers/hid/hid-ite.c b/drivers/hid/hid-ite.c
> index 63908f24b5241..d76a663696678 100644
> --- a/drivers/hid/hid-ite.c
> +++ b/drivers/hid/hid-ite.c

[ ... ]

> @@ -67,6 +75,24 @@ static int ite_input_mapping(struct hid_device *hdev,
>  	return 0;
>  }
> =20
> +static void ite_profile_cycle_work(struct work_struct *work)
> +{
> +	if (IS_REACHABLE(CONFIG_ACPI_PLATFORM_PROFILE))
> +		platform_profile_cycle();
> +}

[Severity: Medium]
Does this silently disable profile cycling when CONFIG_HID_ITE=3Dy and
CONFIG_ACPI_PLATFORM_PROFILE=3Dm?

CONFIG_ACPI_PLATFORM_PROFILE is a promptless tristate symbol that
evaluates to m when only modular drivers like CONFIG_ACER_WMI=3Dm select
it.  With no Kconfig constraint on HID_ITE, CONFIG_HID_ITE=3Dy makes
IS_REACHABLE(CONFIG_ACPI_PLATFORM_PROFILE) evaluate to 0.

Pressing the performance mode button then runs a no-op work handler
even when acer-wmi and platform_profile are loaded at runtime.  Adding
imply ACPI_PLATFORM_PROFILE to HID_ITE in drivers/hid/Kconfig would
promote it to built-in when HID_ITE=3Dy and ACPI=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-phn16-73-h=
id-ite-v1-1-0937b89e834a@proton.me?part=3D1
