Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641881;
	b=gdAqt8PnLqdzJnXlvndQ4VdoOf0UdHKEZdsmQv3zPBmm3iHl2Yqm4yWNoOU97VBbpkGp
	 eBNYK5N648Mz0i1auu1h9Lgz88UHrAagbWPM6oh5M+zvS0bw7nq8sUSBT1ezqKGLAeR33
	 5V4Jq5uUmcahHzefsMgYYFpm04Qj9Um8MZT263QIXduDFndAN5b6v1RbsNBRgEjzMHbL8
	 x+K0hgIj58fyx1ndgjodHZUnw1VKOBq03gr3W3oRGAZF/RnWWuKLOv/7lyAETcffiPn3C
	 XkojE7wVc9HH69UyuVI7gp9l3lfOJGESEBa/dCGrRTwvGKt2vgbE7FWxk5QgustxB9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641881;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version:X-Virus-Scanned:X-Virus-Status:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=A4B8WVLPCZwTZtA5mZxuzfkaxHBcvnCRDlLVwPOiYcg=;
	b=iavFFxmabdytYZnYQx68f+RtyBRaIMpyzi7pMxpImKiDloohF8wz6UK2s2XX84hrHnnH
	 M7aYTpV9z+Fn0gatsT4TULi+bmjeSCdnigWhkHOYj1Rvln7JWyIXAqIpg8kGOF/bMh0yM
	 nMBU3A0gaYvuFcONiRmT4LbNmGrnvx+5jZ3UPMfbELKk9aBR1lyMQaipUcJjkYwv4fjcc
	 Bs6enyuo+Xol25R7k8S6vsYaebKr/8bHbu9tMA6edibljuO+Aaa50tvB05Q0TvJaoHMtg
	 k+AMKUrb2Nx1k5qqL7HUau3LTueQgeLkE1uCY9Lezc17gyoM515RUwYy2Lft8dbS8CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morknet.de;
	spf=pass smtp.mailfrom=morknet.de;
	dkim=pass header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=Ki2D7d4p;
	arc=none smtp.remote-ip=217.72.192.75
Received: from mout.kundenserver.de (mout.kundenserver.de [217.72.192.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDF1606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 11:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morknet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morknet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=Ki2D7d4p
DKIM2-Signature:  i=1; m=1; t=1796641878;
 mf=PGxpbnV4LWRldkBtb3JrbmV0LmRlPg==;
 rt=PGxpbnV4LWlucHV0QHZnZXIua2VybmVsLm9yZz4=;
 d=morknet.de;
 s=s1-ionos:rsa-sha256:EA68tGpO8FABANt/1lr6i7TuLM2X
   qvloMwkvzm++T0QjIItW+2chSNaLsqcKXXUvsfGVGVSs5ayQWA/uZ+83moGooPc4dK6cw999j71
   JXOp4ar1ktGXsK0H9XidvSDUD0dByXBBgNtsgajXY3r0LjIXdByyILpVOMx/r4agKSbbtJQ2mvv
   GsevpoVvGyQPwJLmRMQSLgd26XLqWSvnPs/34my4T60mopT3YrFVFmiDgq9a7BVNPR2g8cbn4yI
   Jq3VA2zymhdzAtnQGKAxM/Np29sUjqAihyB21WFQ0SU+OGqXCsBM5m07++YEI/z1BBI/VKdwbSm
   CRTr7VMOJiHcPw==;
Message-Instance:  m=1;
 h=sha256:
   34Vbb0ksDb2nJ1ZDz8LQsNg2b9wx8qbD7cnm9rP2ua0=:
   Vv79JMrWHkG9qu1i+P3PeZ+7yQhHr7ttOLNez6W5HrU=,
  sha512:
   1+rBYMSQzkRofhDX39zEMJskZhr1Rc/qXJMryoDa83cbSRlwIjqEt4UUWGggwqTT+XsqUec548AAAu+cQjSGqg==:
   tnQSQL3YhifeuscmIb970M9whatoetbBrPC+SaAXX3NXbsagmy9FhDTIfnyP8u8dEkrOj7M0VMo4uKylCne0Ng==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morknet.de;
	s=s1-ionos; t=1796641873; x=1797246673; i=linux-dev@morknet.de;
	bh=A4B8WVLPCZwTZtA5mZxuzfkaxHBcvnCRDlLVwPOiYcg=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Ki2D7d4plVUgjXWAiEeUx72s6uu6GuoyJDHuvoKqEWRTc4bkdAmyck32MoP2ZxkO
	 xHTXQs+IJSLhjLpaFRUORMxUAsRYvk0DxfEpmj+51e6KJTxd03FNkCz60rNv6nPph
	 5wwrP6Q8VvMucY3FxSD+NqWRflt9srKzRl7aEg/1u+DVpR6YYzJeU/wUN8kJyHVWV
	 kSH6+c3HFQ+yHz9mPFUubtukLSP8DEG12Tsf2lXIGDiYrCkkL2j4CIfJZLV3JA4NA
	 ccsaxCNDya3aRrPBdv2+4OEha0lysI2jVdHCy79v/92tZtmLENXyFrfJRsRtEfENF
	 MZd69FVkXcdfDnRFwQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue107
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1N2mWA-1ybBwD2fQC-00y4Rv; Mon, 07
 Dec 2026 12:11:13 +0100
Received: from sagittarius.morknet.de (sagittarius.morknet.de [192.168.19.11])
	by mail.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B7BBCAD3335656
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 7 Dec 2026 12:11:12 +0100
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by sagittarius.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B7BBCNN614793
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NO);
	Mon, 7 Dec 2026 12:11:12 +0100
Message-ID: <0a82b9c8-207a-4c71-a5fd-2705e2e8443a@morknet.de>
Date: Mon, 7 Dec 2026 12:11:11 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org,
        linux-m68k@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Debian m68k <debian-68k@lists.debian.org>
References: <20261201164021.1170152-1-linux-dev@morknet.de>
 <99f5d4890e592841187d73efeb7f4fa5@gmail.com>
 <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
 <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
 <c74bd1b7-4a54-4ad5-ad91-42130291bd54@morknet.de>
 <8ac9fba1-e1f1-4df9-a366-f124e8fab46e@app.fastmail.com>
Content-Language: en-US
From: "Steffen A. Mork" <linux-dev@morknet.de>
Autocrypt: addr=linux-dev@morknet.de; keydata=
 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
In-Reply-To: <8ac9fba1-e1f1-4df9-a366-f124e8fab46e@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 1.5.4 at scorpius
X-Virus-Status: Clean
X-Provags-ID: V03:K1:REoRoREObHV37OsuYVyQXHoIMTw3hZm9wgCeD96a3nzV5joCVQs
 vLReRAMdKZRrFett+VA+vlYcUEATOiOrAXKdxhVMPrVeNSHdprWN7Bj+vmARpOF9DqQreji
 IhiMq8qezHmNN1tDStbxM62aDJOxwMqq6EaBskU5knOV5zb8DG0AjoTlUFwkyIQftnFfXba
 zo6BV0vU7jX+/QJeV9SqA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:G5O/ROtfCRE=;8wiAzSQ9RAEuAj80MEQSSrMIaLT
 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

Am 07.12.26 um 11:56 schrieb Geert Uytterhoeven:
> Hi Steffen,
Hi Geert,

> On Mon, Dec 7, 2026, at 11:47, Steffen A. Mork wrote:
>> Am 06.12.26 um 17:33 schrieb Geert Uytterhoeven:
>>> On Wed, 2 Dec 2026 at 16:53, Steffen A. Mork <linux-dev@morknet.de> wr=
ote:
>>>> Am 01.12.26 um 23:10 schrieb Dmitry Torokhov:
>>>>> Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Am=
iga
>>>>> console keymaps working, and Roman Zippel pushed back against switch=
ing
>>>>> to standard Linux keycodes when this came up again in 2007:
>>>>>
>>>>> https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e7=
8c@mail.gmail.com
>>>>>
>>>>> It has been the driver's behavior for 20 years now and changing it w=
ill
>>>>> break setups still using existing Amiga keymaps. Unless Geert wants =
this
>>>>> change, we should leave the driver alone.
>>>
>>>> IMO we should rethink the 20 year old behaviour since there is no
>>>> scancode mapping in evdev and X11. So X and espacially xterm is unusa=
ble
>>>> with the actual amikbd.c
>>>
>>> Unfortunately currently I am not in a position to test this.
>>> This definitely needs synchronization with the distro people, as
>>> recovering from broken keymaps is never fun.
>>
>> I know what you mean. ;-) I'm using Debian/Sid since it is the only
>> currently supported m68k distro. Based on the pc105/de keyboard layout,
>> I've adjusted the Amiga keys, which differ from a standard PC keyboard,
>> on both the VT and X. It's a lightweight workaround that should be easy
>> for the distro maintainers to merge.
>>
>>> BTW, which X server are you using?
>>
>> I'm still using fvwm on my Ubuntu/x86 machines, so it's straightforward
>> to use Xorg/fvwm on my Amiga 2000 as well.
>>
>>> AFAIK there is no more support for non-packed frame buffers in recent
>>> Xorg releases.  XF68_FBDev was removed ages ago.
>>> Same for KDrive/Xfbdev, which gained non-packed frame buffer support
>>> just before its early retirement.
>>
>> Xorg/fvwm works fine with a BSC FrameMaster true-color gfx card running
>=20
> OK, packed pixels.
>=20
>> the resurrected fm2fb driver.
>=20
> resurrected?

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/=
?id=3D7d4a8a804cd1a3bcaa1a9a38e87517ead3130ca1

> Gr{oetje,eeting}s,
Greetings

>                                                 Geert
=2D-=20
Steffen

