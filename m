Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796498973;
	b=IfUj2to3Go8eSkWPZ83l7TdhM/eM2Ja/TkBENbaJNi3pCA/orCXMwtuRtteg85h2s2Sn
	 sio4q8L1Ddq9dl/LuGy0POrnUhIR0m6NtBtE1NnG/7bPLAI+WW9WBwxrQnyUxu3X+QuCr
	 P8Ye9qJZAGDTygVsAD21gCRzVqUS73+2bTUDTDSpWQMeGLnY3zI+fb9Lo9a0oyRT25+13
	 /sk8NtKvTxEtNqBEIDNw0FlHMPSXsRdEttJsPn4rlaUdEFqFOzQVqVqKEUU579DECj/2W
	 UghxqrjVkT1vFXkidBYyAdfbaNQZK36qudZ/P81ugS0YmPYoIbS/DN+x4LSRmbSEuuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498973;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=kImOQgXul8Ol56dI3Mo+rMPDZax3MFMsqJJtKCafRVY=;
	b=sNdp2EtWq1/PXvVKEU6P7b8kVsUmwsssX/RT/wjgj5p/hnX0tf9dKHJwPD8TlhIb4IIO
	 UCbgMhcj0t8LMDxJk0E9FEK3XD/Os326ZBzrtfO/ORJmLwriCHEhbMG17TuMMpGhgiWYH
	 QG0Vj8ZsP+q3uuBjvBZan7G22XaR1Ai0mUCVPgfjxmJq4B1ikM92HFhRZIhCPTcjhozW4
	 BbwzhFa1f5iIPXOZ+hrmttDukiWHZiSiQxprOQvey4/WLbe9545dqLbETHeADiR/jiEQj
	 qrBR+yJJb9iGfyxpr5NSaldGhkaBGAbZMkcYHkgl9k6Khyzc8NwS1OxKC8etU5FZMBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=ioc+6i67;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A549606A31F
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 19:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A549606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=ioc+6i67
ARC-Seal: i=1; a=rsa-sha256; t=1796498970; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kZIsUxIVKizc+izk3Ysxg1O154yyd6hQB4hMxInqrZzlC/WJs8hVWU8UzewOUoCr29yF+XefFH3jlfJOTxL+tcCrrUvMty1VmwSHRwC8jSVa4SfzraALxqxN+AwUf6DsHrSoPJDSNEnQyX60hGtoyn3sJqNQQhYH1NdpEw+3bOw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796498970; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=kImOQgXul8Ol56dI3Mo+rMPDZax3MFMsqJJtKCafRVY=; 
	b=TceK+M940aZXnrHWdqgQBuG00I8tKq2pndz8IDX03ajMFpVF6YfoFFxmpATWThpJDVYx2cn/Pa+T7zq+y+8M91FHP5RvsffndchBmm32JRST5bT9AMhluBBF+kS/lPO7XTPsRitTmE6Pkvw5iIQYJgMa2mFXAMaLYQU3QwOuFOw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=ioc+6i67LgMKhaiuaR1Jq8A5puudK8HE3l2/EgMy/0LXxNK8RCkjflH4J85HkL3Y/stkXaTgAKAHHTJHqMyG8UrPiBI9F3yifCCMtb0+0CyPHo8UW2BxSuORDcDI6aqBjVOgzUGu67i4pv807K7Fi7vqktbyt1BtjY0xS5gh/roi6i+q5R9s32DDeO9bIlkl9KH3lam89eVjWVQl85AmksAZBc5MSVp1HIg3igS2suGyWamFkdNUvcTa4qeYNmXuCe/3PsotqaOjALs58O7FGKNo3dtcBGPKBJOk1pRe08FRXZOMsK1MEIPhfe0McuAJ7mAlAA4SWvdTe0nwAzO7Vg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=kImOQgXul8Ol56dI3Mo+rMPDZax3MFMsqJJtKCafRVY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796498967092642.7511075620333;
	Sat, 5 Dec 2026 11:29:27 -0800 (PST)
Message-ID: <e8c5d4df58187eea7afb7b2b7c5dc073e7b5d7b6.camel@rong.moe>
Subject: Re: [PATCH v7 01/13] HID: haptic: Get rid of input_ff_destroy() in
 error paths
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-251834@kernel.org>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
	 <20261206-hid-haptic-kmod-v7-1-3eea47035836@rong.moe>
	 <sashiko-outbox-251834@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 03:24:22 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi All,

On Sat, 2026-12-05 at 18:58 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] HID: haptic: commit message inaccurately claims driver cannot
>   build as module
> --
>=20
> commit 2ef7c6fa04e1a243f8d5cc147ccdc1f44d78bf30
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic: Get rid of input_ff_destroy() in error paths
>=20
> This commit drops the get_device()/put_device() and
> try_module_get()/module_put() calls in hid_haptic_init() and
> hid_haptic_destroy(), removing the error paths after input_ff_create() an=
d
> the input_ff_destroy() rollback.
>=20
> Link: https://msgid.link/f44447354f28c295e79a025bbcab7a4e@gmail.com
>=20
> > Due to the driver being unable to build as a module since commit
> > 083a4f3f3cc7 ("HID: Kconfig: Fix build error from CONFIG_HID_HAPTIC"),
> > try_module_get()/module_put() is needless, too.
>=20
> [Severity: Low]
> Is this rationale accurate for CONFIG_HID=3Dm?
>=20
> Commit 083a4f3f3cc7 ("HID: Kconfig: Fix build error from CONFIG_HID_HAPTI=
C")
> only changed CONFIG_HID_HAPTIC to bool.  CONFIG_HID is still tristate and
> drivers/hid/Makefile links hid-haptic.o into hid.o, so with CONFIG_HID=3D=
m and
> CONFIG_HID_HAPTIC=3Dy, hid-haptic is still part of the loadable hid.ko mo=
dule.
>=20
> Removing try_module_get()/module_put() is safe because commit 2ae35f090d0=
2
> ("Input: destroy force-feedback device on input unregistration") destroys=
 the
> FF device on unregistration while hid.ko is still pinned.  With Cc: stabl=
e,
> attributing both removals to that commit makes the backport dependency cl=
ear.

Well, I will rephrase the paragraph.

Thanks,
Rong
