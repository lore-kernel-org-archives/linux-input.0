Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879979;
	b=nbfwghqS0vxYxNqaSGWzBkMekHfpP1Ir908m14Plv6g/CdDh0KLlQbs/K1lia02PaBdp
	 ifI64YCh+95OYUfmV2AMfWrV3D7dhiotZu7rOPhZjv6PyihMTe7AgYbUnDAfsJCWg0wiR
	 pilOzgsEWvONcN8K0UpHw1cyyVh153e8cafJO1AujlJxF1U8a6jkvt4ap/8xYHWWnhDlM
	 C/EkaWYtYWHR2dupC7hPc2Oz12ZLS5lBjRM3aD1+7ZXvnIpfVpdr8Ci3CP0JMwUQV8Ohj
	 kQ9dPZQ7euympHHLHtS9GAnJqH6GSIGNPUVvQie1VP4gUDgt7ghHwz4aLBwCy1FtI4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GrdgvK/VtO4H3mPGZDiiS6mB0K7RIU0rtFEimYoZjJs=;
	b=Ssf6Ty+BBwSPkMt+SokljhzDDS000ZED3fM+LE9W7S5xyRNRoXxVIGyC74LzQ5XVGeUN
	 9zJZ0SjcL07AV63Y08QLrSc7kbqiMrV4H+L6xZCf4kVr0Sj7USg/PDDMLrvjo1i9oSmx/
	 1HUcuKksulkJIFZjB+vdvovPT+bU3V6pTHhpyrcfm5zA+wO3PmemOGu0oQuTyeqRVWud9
	 5aSflmI3Ng8VXO2xiB6kak8RwHL9r4TvJL4RTkhtwZtQMwzfULRyLSnKLVKOZ5LWYJCAa
	 09bpgQ5P7WXejgUnf+9gEdQIfrywc5Ql0kaStgTSGsuQizxjrS+qd4vSUBVIQI6zqyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PesZ/rfL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA9C606BA58
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 19:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PesZ/rfL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3116C1F000DA;
	Mon, 21 Dec 2026 19:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879979;
	bh=GrdgvK/VtO4H3mPGZDiiS6mB0K7RIU0rtFEimYoZjJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PesZ/rfLZ61NPw6dD5BFGOjAh77q3rPL8xvU51tt52jVx/iApS2UTaLK0LPX2Vleu
	 39ia28W/nEowxfO+By4RT4bTjLkjHAEqEqMO72zWJy7XHc3t2aSQUSn4tKp/Vj+5WY
	 SvJbJ4jAAXDDuTa51MK7MeiiRUHxy6SHXtqxYzLBbeYYj1iQ9Ubr1K/dOscmGmzsfF
	 UnZI48nN1Fkk4EzpsMJTGHelCt9vUZucSfJXwuc0vXUNVsH1JOLFi/aT+dJvo2wGML
	 xM1HAzJoKJsnYBlSHCqWjZreZ8rifDHMrZ8rNqYZd/N8dBDB9wrNPrJujE3GM8oqh5
	 HNSLJuIjUHezw==
Message-ID: <sashiko-outbox-282704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] HID: amd_sfh: Add support for newer AMD
 SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261221171316.1184659-706-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-706-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:06:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: amd_sfh: incomplete MP2 1.2 backport breaks HPD and
  device-mode reads
--

commit 8f055c59d486381dcac3a36c4c1ffb5d2526ef22
Author: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

HID: amd_sfh: Add support for newer AMD SoCs

This commit backports PCI device ID 0x1152 (MP2_VER_1_2) to the AMD Sensor
Fusion Hub driver so it binds to newer AMD SoCs using the MP2 1.1
initialization path.

> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh=
-hid/amd_sfh_pcie.c
> index 061a63519d441..a982175f65524 100644
> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> @@ -598,6 +598,7 @@ static SIMPLE_DEV_PM_OPS(amd_mp2_pm_ops, amd_mp2_pci_=
suspend,
>  static const struct pci_device_id amd_mp2_pci_tbl[] =3D {
>  	{ PCI_VDEVICE(AMD, PCI_DEVICE_ID_AMD_MP2) },
>  	{ PCI_DEVICE_DATA(AMD, MP2_1_1, MP2_VER_1_1) },
> +	{ PCI_DEVICE_DATA(AMD, MP2_1_2, MP2_VER_1_2) },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(pci, amd_mp2_pci_tbl);

[Severity: Medium]
Does backporting the PCI ID alone leave HPD and device-mode reads broken on
MP2 1.2 hardware?

amd_mp2_pci_probe() routes MP2_VER_1_2 to sfh1_1_ops, but nothing in this
tree checks MP2_VER_1_2.  On MP2 1.2 systems with HPD or device-mode sensor=
s,
get_input_rep() and the amd_sfh_*_info() helpers still read legacy C2P MMIO
registers instead of DRAM, returning zero or stale values to HID and PMF.

Should commits 6d7898e93937 ("HID: amd_sfh: Add HPD support for new AMD SOC=
")
and 00ea7767d719 ("HID: amd_sfh: Add device mode support for latest AMD
SOC.") be backported alongside this change?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-706-sashal@kernel.org?part=3D1
