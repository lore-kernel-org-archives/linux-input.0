Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640457;
	b=VrkdT2MINQx9iaCNWkIZKlIUGryQUJMZavGopdr4OjFyuOzNf3nSEhuVtjSkwGMNBEjG
	 o+/cOXu4qvsVjmy4niDwwxaE+DhVGUKHx9q2eVgZgvAmPhMMg9EFkydquJUGg7mlPmD7f
	 mTjL9zsNkvAAx4nNGmeqo2gPL2/+LCWWcXzWYM4bjm7T03uEvswykKPT3mxWX6zaN9pB2
	 ByaUf97lZLNT/kxNcyZ1uAMriSwZUM0VZo1QAvLzTClLSlrwDb+XuBmCf2fM26eXBlHDv
	 oqyqlRz8ATiIS07ygBd3YF+DfADSRJ8fRqkdEZs9EOKTngpVTWMKKH2nNjZ/VLbakIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640457;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version:X-Virus-Scanned:X-Virus-Status:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=YsnlzlzxeW4qIs9XXOZS+0nI4MkXqvYmr5fH9mMORtg=;
	b=G4P43MUqZz4ZBzLxuCVGXwifwWz8EcPsxV2m60hXzg+XKYX8B1O+HzyIlPAHqas7NmSh
	 kvhMJQg4gFcsJu7IOoZeTS2LnE8vaofU46Qc+36Lh5M1SPt0khEBtkE3lExeXsm1+BNuj
	 33csvbeq6lxNU/lZZ3FehcRB55ZT9a1yxl7AHiYsqmbRF+rXw5RTJZ6cc04yOs2f2x1td
	 j1r0arVz6+q9XtZDXtt7HtzDuczPS5FTE4UuPCPG2zPFT7AZ51/+5M/RkklOTMjwNVUjQ
	 4T8Sn/3aqQiGOdxwwARov0RRppZIkPGSssuvKlkIuM150zzCcOFf2yZ3fV+eWrjBR8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morknet.de;
	spf=pass smtp.mailfrom=morknet.de;
	dkim=pass header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=urDUsqG9;
	arc=none smtp.remote-ip=212.227.17.10
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.17.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320A3606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 10:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morknet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morknet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=urDUsqG9
DKIM2-Signature:  i=1; m=1; t=1796640448;
 mf=PGxpbnV4LWRldkBtb3JrbmV0LmRlPg==;
 rt=PGxpbnV4LWlucHV0QHZnZXIua2VybmVsLm9yZz4=;
 d=morknet.de;
 s=s1-ionos:rsa-sha256:YV9GLXJAsMKkdl82w7X/0fNq6dJ6
   iHz3TIXp3BjokRc2sHa8H90lxXmbLHNr1N/I2iGJUZPm9uVYmLIwAwNwvizM3f2aPEaIRmpumTf
   4ooNR1P8cyKYdKxZ+r3l4EqJfhT73aOY0YI9J3WuD7Rm/6XWzZHlG9fyr4NBjj+wKjM6FkFT0vE
   rKMD/Y2D8DhzECBlnE8mEr8Hrc1WooMWcIB/YQ7vZwtN4FkCtfAZCL7v90GEa66jqoJiXZcswRn
   Pj9nBTMZVatlLgqdxCZH32cL1VVPEq/0AUI5qHvTdzaaSBcnPI2FQCvDWd2Q5upRrmBZaq3B7sy
   ysnvdJ2yloTJyw==;
Message-Instance:  m=1;
 h=sha256:
   XEUdkqUWsJXX6WIfBvrW7vlzAA3Tqx1xs7VmIno3uB8=:
   FBU3gAW3isTqNUe2vpJJW/FgcPLdrxTqWlY/7W5fv/s=,
  sha512:
   faDmw7TA7fzDWTYkvASwTwHv6YSFtSz08vvYAsAikf9EptaR4t4u4cUmyQJtzoGq2Xbu5/es6uJjPJkbMT5O7g==:
   WPJHzcdg1cKBJ1SA+RKS9HoeGoLLy+Gg1y4akisMQOnmnctJapQnqEMnV91fW+5EtwhPKiRZq/mTAlg5cKkmgQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morknet.de;
	s=s1-ionos; t=1796640441; x=1797245241; i=linux-dev@morknet.de;
	bh=YsnlzlzxeW4qIs9XXOZS+0nI4MkXqvYmr5fH9mMORtg=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=urDUsqG9AhTD7fYOAtxPk8fdX6vH1VZjcXXxcdTmWnOyjA5WtCxmxK8MmrfLfbgg
	 aSYzZAbUMNXyOgdgQzeg3pUI/dvZmv1sayQpvTh4LGyyzXIOtGaCbg1+zxnyn+cJm
	 Or0FPdj/izFWSxfI9mYbZ8BTOHz+dza0VWri7exsr4X6OE2D5BsVAq/IKiCqLLDvn
	 jKeyX93M6f8Dt5+Oh+55aDG/uNBylW+tdQSUxqRnRn3auNZQ+gs9Pisa8hEe3JqMO
	 nA9p/9J3+aildLc+w5T0QvXn5028NkAgj2Xw56ajhST+wdHDKz59/53NrWNxAUowC
	 TtJ2fvHC/Qz66xsyVQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue109
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1MhUDl-1y4v7L3XoB-00k0rQ; Mon, 07
 Dec 2026 11:47:20 +0100
Received: from sagittarius.morknet.de (sagittarius.morknet.de [192.168.19.11])
	by mail.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B7AlJkt3326285
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 7 Dec 2026 11:47:19 +0100
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by sagittarius.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B7AlJrM610523
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NO);
	Mon, 7 Dec 2026 11:47:19 +0100
Message-ID: <c74bd1b7-4a54-4ad5-ad91-42130291bd54@morknet.de>
Date: Mon, 7 Dec 2026 11:47:19 +0100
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
Content-Language: en-US
From: "Steffen A. Mork" <linux-dev@morknet.de>
Autocrypt: addr=linux-dev@morknet.de; keydata=
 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
In-Reply-To: <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 1.5.4 at scorpius
X-Virus-Status: Clean
X-Provags-ID: V03:K1:n+Ofe+/2FfnQVo9Ju79fl/o5NGOv3Q9m+CFpvvB3Z5UuBdtKyS0
 wdP65niSXSmaxDuRdWfyO6D8yWAqUjgtQSW8tenrutHHgQ4GX0Omk6EammUDHJBEagrEmCl
 3ehK/kBjbfkHzW0TCvFUh4RSzgLGbsRqof2HlXrg1bKBw6UxCga2tpYajhiDrXs2J3P7nct
 Jx++p3RL5XgMZPJgwgSlA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:hKZKZ1P3rfg=;qHvbNpnzdYLT78zJq3+f6NQZRrI
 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

Am 06.12.26 um 17:33 schrieb Geert Uytterhoeven:
> Hi Steffen,
Hi Geert,

> On Wed, 2 Dec 2026 at 16:53, Steffen A. Mork <linux-dev@morknet.de> wrot=
e:
>> Am 01.12.26 um 23:10 schrieb Dmitry Torokhov:
>>> Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amig=
a
>>> console keymaps working, and Roman Zippel pushed back against switchin=
g
>>> to standard Linux keycodes when this came up again in 2007:
>>>
>>> https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c=
@mail.gmail.com
>>>
>>> It has been the driver's behavior for 20 years now and changing it wil=
l
>>> break setups still using existing Amiga keymaps. Unless Geert wants th=
is
>>> change, we should leave the driver alone.
>=20
>> IMO we should rethink the 20 year old behaviour since there is no
>> scancode mapping in evdev and X11. So X and espacially xterm is unusabl=
e
>> with the actual amikbd.c
>=20
> Unfortunately currently I am not in a position to test this.
> This definitely needs synchronization with the distro people, as
> recovering from broken keymaps is never fun.

I know what you mean. ;-) I'm using Debian/Sid since it is the only
currently supported m68k distro. Based on the pc105/de keyboard layout,
I've adjusted the Amiga keys, which differ from a standard PC keyboard,
on both the VT and X. It's a lightweight workaround that should be easy
for the distro maintainers to merge.

> BTW, which X server are you using?

I'm still using fvwm on my Ubuntu/x86 machines, so it's straightforward
to use Xorg/fvwm on my Amiga 2000 as well.

> AFAIK there is no more support for non-packed frame buffers in recent
> Xorg releases.  XF68_FBDev was removed ages ago.
> Same for KDrive/Xfbdev, which gained non-packed frame buffer support
> just before its early retirement.

Xorg/fvwm works fine with a BSC FrameMaster true-color gfx card running
the resurrected fm2fb driver.

> Gr{oetje,eeting}s,
Greetings

>                         Geert
=2D-=20
Steffen
