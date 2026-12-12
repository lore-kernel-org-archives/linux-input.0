Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034228;
	b=zXtftNnmS0Z2HgMAjxQkY555B0Hac7iI9TSof2Mfr2JGrf1A6aEGAIIn5WsogxCBXV91
	 h2KVNFv4Vhj+/vfUGGMhnopH4PbsER7nxd4lQWsiyxZ8xytfw/yuHsMdP3ecwpJBhPCee
	 mtX3qMF0GU6lpWp4pM4doEbePKeNWTQZX2CMQwlyPS1tdJXxzETeBwgruV1cf5oNVLYQg
	 WdBcw7JEYEItk/vKgYOki5GDEMJ7A0fmzSo4Me3PpyEJH8Duww6EYW4CoRNAIpBbj2Ggf
	 Vl4QqoDsTAt7o2hZkBOy6/JXXCC3LhedTNrinCm1tpi42n9DlbTBUV+clf5Hh5PO/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=myjOX14mGeNtqSRUvp1+ZupCiNfYxbdkgCvdG2uV5hY=;
	b=J4wq9GfDc2DiXxiCbDYQiEeLgMj4EwFfqK8cy4lTV1uc02RsDPOoSQeA3Zsc+J1XdjuS
	 LqlnowvZNEFKCtNUjqtbzzjdy7lueH7Rmav2FvqcVCXBQ2o9LUzpoXSbP4nDZ4H1m/bi7
	 kf24eBGSg/RS31/36nWA9E5fKlNAxN+m7HnhjXV2iewfvP1hvzGsEYxVS7z1XcpW7pmNH
	 N87NjX4UsZZxeYYMGNK4qDQNtgD8lGey3oKbAmeEbobMt9sMPqNibns6aOpcM4/vWC5M5
	 EBZYPgq01rkY8VdKgFgZp88s53+DXi+Og3hUwQ0PRCTE/SY5N4qKUlCoKz1cJOEXuXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdF4TqJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A63606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 00:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdF4TqJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 934C41F00936;
	Sat, 12 Dec 2026 00:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034227;
	bh=myjOX14mGeNtqSRUvp1+ZupCiNfYxbdkgCvdG2uV5hY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AdF4TqJZSGdQOLoY/2iZJMM0st/92sKn1dOLMwpKB0Zy7dHJtbc4MZCQAegc9SZQ7
	 SGHPWYxG2bIL2aoLqANjNtGw3paevqXGt0zRX3PQppwWYqQqomhkNhEesF1QAIvsKJ
	 8bL39wbl3Nvwx2EHq5Hisrq/9yq2nNrhyoMEDhx03ajiyX1Y7OrK4b+HzmGj3TX1yL
	 UhyJpl6XeXALyPThagJ84HFYPRmx3XUQXWFzb0zTE3fUsh7c8W1kguYnLMhTt6WMFe
	 Tc0NaIX+ffd/p6kPq/4I3JaBPDlkf6J53+ywNcD7/OFRLJTgvuWGX7sHwh1VA+1a0w
	 f3AfCkq7u+U4g==
Message-ID: <sashiko-outbox-264759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: atkbd: add deactivate on IdeaPad Slim 3
 (14IWC11)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andy Taylor" <a.taylor.4086@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212000636.4321-1-a.taylor.4086@gmail.com>
References: <20261212000636.4321-1-a.taylor.4086@gmail.com>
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
Date: Sat, 12 Dec 2026 00:10:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] input: atkbd: commit subject contradicts
  atkbd_deactivate_fixup() behavior
--

commit 3b87b4a310e4caa2000b8c5b86929695e24fd6b1
Author: Andy Taylor <a.taylor.4086@gmail.com>

Input: atkbd: add deactivate on IdeaPad Slim 3 (14IWC11)

This commit adds a DMI quirk entry for the Lenovo IdeaPad Slim 3 14IWC11
(83RQ) to atkbd_dmi_quirk_table[] using atkbd_deactivate_fixup.

> Input: atkbd: add deactivate on IdeaPad Slim 3 (14IWC11)

[Severity: Low]
Should the subject say "skip deactivate" (or "add deactivate fixup")
instead of "add deactivate"?

atkbd_deactivate_fixup() sets atkbd_skip_deactivate to true so
atkbd_probe() skips calling atkbd_deactivate(), which is the opposite of
adding deactivation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212000636.4321=
-1-a.taylor.4086@gmail.com?part=3D1
