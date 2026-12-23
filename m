Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798038265;
	b=V/GMh9BQHM2IUCj4KWyxuZe7Wnk6b5BtUvv2xEZpmc5ZmbSvuPaLaOieVAfvpRNaJuYE
	 xIbIOXX3KYBHHGU3hcVXqLqOS29w+6YacKYUvtkCNrjDzE084RyE02xy3LF8IPnhMA5ej
	 KZM8+ywOO1zbBcTK7FUCYkvEWJoe82VMBo9dW+ROElVkfmUGxnlQntbIp/W+bo0lN3Z0p
	 7u94pQRnK2lekUDeyMhH1EXJKB253Qz/bu6JyHpArkxHl5yFD/1/muhitd/qLpYA6xAFM
	 pkla4Bs4AkwLKU/IiXHa7yiEz+zygjSe4Qgv5UsaPwJdSx9JC4blgMOcvUuz8U9trMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ud9KzOAEJIvfbDx07gKCtxKwvY53PmjodjQMpGQyb3w=;
	b=dB2K+d5oY1HcA0T0irBhU5SXjMKrl7FN4hFxUffcrsx8LP4fm0JPkwNgM3Z5Qfe7Bw2y
	 Oi5VwcnhpTXs+pZLGe4DCmldkpdqY2/Wl7gqEvOeXInYKCfIm2VwudjG4V5FkK+oEQfr5
	 2vByWD3I1Y9QnoKGwHiMSWf3zrZYKVKzBGTCjMzSCrDJuZWTzsEl/HTE8vlwpnQYYkj+k
	 4HY6cDz6WOr5mrILG6NXDMRH6gRqXCwsvpSt566ukoJ6iC33pyQ7BOos5Dt8AK6ZADwS1
	 EHV+lmrVJZZKTdm5qMnYnpCC+tCL2uUIoA20BYrMjqGdWatzHcA+ASEiRvw0zzYu/8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qd4BdZ23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1B8606A33B
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 15:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1B8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qd4BdZ23
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so2193052a12.0
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 07:04:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798038264; cv=none;
        d=google.com; s=arc-20260327;
        b=lIMP1uYOqzVUky71QPOFKU3cn9WxMcN5npj45dx0LooSYvEbykBsSi6nyCVvK1FaEc
         CK5YsbW/bVuQwxXPrxbBovCVihXNov/q9xtFkWUrL+1uUm1BlBrvnlFtuje2ho2tNXaf
         FIL52mpT2FUYXViZHHbOFdHmUF2hQODd/XD8kfQecTKr/zpPRG3Zz2LXp4Kkn2exqIzt
         egRLfbfZ3iSCG0znQLahNN75svDoCOMiVY+LZyxQEcWQppcTWzQjZ3xGOl3meMRvHmS/
         1V8foi0qP5xPF11KbLMm1/4xWGmUZfUJuxDeZZMpjtD1srszWw+YOnEvSHnVLHcbsGYW
         ioDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ud9KzOAEJIvfbDx07gKCtxKwvY53PmjodjQMpGQyb3w=;
        fh=wMD4squa8H//5pS+xyAAQJCdAyx9m4wxG50iTpilWXc=;
        b=ZbteNFkXltcMNO1Hkso2qv7c8jH20jIc+0rouN9Ps0rfKnVS1Mj6SYOTpUsck7Tvg+
         ZsBAKVyf+ELhgYCxKDKW0LfUKNDag27MzyRV34j9jMM96iJl2oCiIT626RWuW3WAsGvK
         8yjsufSafBy4vbIqsCkW0UgIoUeSvj6ubGKAyKS2fWLkNb6GAZsVIHlxw/VOq2ze6IX/
         6iA32wfgKxhsB8grtrlfOnVFXKialzVTvTWTKOgPQqmQ+kjBJupX70mOrL6flBNHVYv4
         lAbkjiW++S+NrHjzGedEzGHJVq9dcgi43/96hz8N+nF1n1C4ESTQy2Uy7S85GEJKCxba
         mM3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038264; x=1798643064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ud9KzOAEJIvfbDx07gKCtxKwvY53PmjodjQMpGQyb3w=;
        b=Qd4BdZ23qhF5raXChq0X1nG5vNfZQbS3eBkstHlN5ZRSKgoGXr5SY0RyeBS4Oh8ffH
         2lWxCeUjMpo53qE9NCD9T/vzrgHtQZk3Es2kYLk7MD2TLu+tpPPnd5lGihV8vDaW0yAO
         OeRP83/XdkToh1ZHJL+bMv9Vksx+UgF8EZ8ndn9kBggA79KwPXOzrl5Lz8lICKqWPICu
         Wb36Orf++UpywzGTLbWJtc/APE93vQLslSqdu5A+6AuBG1XPw+NecxXb0MS0vR5PpACH
         s/22fURxLUdGvBk4nnl1y0YPNy/3cWV5hSdWMpOeBdKYbG8OrEF2n0FQ9eEP/JwJ3dyv
         8M1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038264; x=1798643064;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ud9KzOAEJIvfbDx07gKCtxKwvY53PmjodjQMpGQyb3w=;
        b=tQdnYkoyP+oiVK4fOI/qHSGTQHkoZE4Z7jAvwDd1CmaQYSQL2NhjwrN0dDTlTtZ7Qi
         aRblfv6lZnfGcjN1Ot/d0ximRXKJygRRyvOPosOzuKQdOzIbGXESvQuf98hHNlf+YATD
         BE4hxT1m/cMrkczOv7jmnBQjd1HO6/ATr8MH54qnORJaMIByuvn1jPRx/KxA3ekgh83C
         EKmZWv/npTF/eFsycUX3k3AzuIW0Lxu3tLJr6QRwlVzAs6/E5ePK3eDIZn4Ptt9kw+nz
         DsuiJUEhOxRMhwTui2pGZJRnmbHGoztgMlGXLQXQ5mbr7izexqK85Ug1qJ/E1ThRcO3c
         CbYg==
X-Gm-Message-State: AB4q+uHIn31Nk1hFOFdLT12Q2JmSc83galLirA52N3Kq3EvrscRKgip4
	uobZh6E5Ien4nNtqdtRCcZDyN5rg5fp7+BBq7zQZyKudPmYmTAF5E7sGeCQIpGeAwOOTrND8+PH
	QWigrmJSPuSX2PiyxBSksFLcV2AoT5xs=
X-Gm-Gg: AZFdTZdOGD43PMvHHprNer9sao5OG1KdMPu0Qah+slrQsSooceSWvJ+b90d7Y9iOkdw
	MC0aTTZ0Z7jdWym6eqoobw5G0MyR3MziJg4J3HPCmIgQdGVWygR+lnIlbppRuFGBV9VoFAQAfA0
	XWm+kpSWkzLceeJ02oOJCZ0ovg0O0hssq2xRKJ1BKUzKobrbkGUYJn/2PKRtA3rGXvBa+kw6pr4
	YicVZ35qwsS0OrSugYQo5jpLrKzuwrDZRzB/P07C9mKEhZ48Pn9mKopoypY8u/f4Kmc6CELr4u0
	QiwtDS4ZBw6bfK7gxba8ySZMM8P5zhKBPPlPfALrCZex9KNEdwySrIMwnslbc+S3xfhi3YIFLz8
	UQg1YnVBViAW2DepsbaekshITo19gGsPuRIt1JvVrNDaqycRs18zU6XiVmXWyraPBWdHZNpcIiM
	SlaQV+UXh4Q8biFM9rC2d21iqW1BZe5UWlJ07aR3sUdH8zH0d+WZS//plEHGGjkgwwg2nhgo4UO
	FE+9zSmdyl9TkXm38chzcDMGRbIgE+fLw==
X-Received: by 2002:a05:6402:2115:b0:6d0:1817:729e with SMTP id
 4fb4d7f45d1cf-6d2fcc61871mr3388759a12.3.1798038263487; Wed, 23 Dec 2026
 07:04:23 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+yWORssgh4=FtPU1jVyEG8C1_-ZBxP3JXOv__=be+BzSXpzUw@mail.gmail.com>
 <CABxCQKsC7QXTdAFBwkzOOEnYzRsULYQUmeuUGTRV-P9DyAJ5mA@mail.gmail.com>
In-Reply-To: <CABxCQKsC7QXTdAFBwkzOOEnYzRsULYQUmeuUGTRV-P9DyAJ5mA@mail.gmail.com>
From: =?UTF-8?Q?Mat=C4=9Bj_Duchaj?= <matyduchaj@gmail.com>
Date: Wed, 23 Dec 2026 16:04:09 +0100
X-Gm-Features: Aa3M54rSRgGKOJkvNlrHsgJHLqyTjjBBs99L62oUgNplsdNcOkGf-rQdgifJWF4
Message-ID: <CA+yWORtwVsqZJYCRUROypgM3ntYVn25OEm2npH2UAYL+tZ4k=A@mail.gmail.com>
Subject: Re: ThinkPad X12 Detachable Gen 1 (17ef:60fe) folio keyboard
 backlight via HID 0xC4 & non-functional tpacpi::kbd_backlight
To: Vishnu Sankar <vishnuocv@gmail.com>, =?UTF-8?Q?Mat=C4=9Bj_Duchaj?= <matyduchaj@gmail.com>
Cc: linux-input@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
	jikos@kernel.org, bentiss@kernel.org, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com, mpearson-lenovo@squebb.ca, cchen50@lenovo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Vishnu,

Thanks for checking that on the X13 and X12 Gen 2 too =E2=80=94 good to kno=
w
it's not just a Gen 1 quirk.

> One question: your script waits 80 ms before reading 0xC4 after
> Fn+Space. Did you see the old value without it?

No, the 80 ms was just me playing it safe. I just tested reading 0xC4
immediately (0 ms delay) right after getting 03 10 00 18 from Fn+Space,
and it already had the new value every single time:

  0 -> 1: +0.05..0.27 ms -> 1
  1 -> 2: +0.07..17.27 ms -> 2 (GET_REPORT itself took ~17 ms here)
  2 -> 0: +0.08..0.37 ms -> 0

I also timed host writes (09 c4 XX) while I was at it =E2=80=94 0xC4 update=
s
immediately (< 0.7 ms) and the 03 10 00 18 echo always comes back around
3.4 to 4.0 ms later:

  write 1 -> 0xC4=3D1 (+0.12..0.25 ms), echo at +3.44 ms
  write 2 -> 0xC4=3D2 (+0.35..0.60 ms), echo at +3.99 ms
  write 0 -> 0xC4=3D0 (+0.35..0.68 ms), echo at +3.77 ms
  write 1 -> 0xC4=3D1 (+0.31..0.59 ms), echo at +3.73 ms
  write 0 -> 0xC4=3D0 (+0.34..0.67 ms), echo at +3.63 ms

> Would you like to send the x12 gen 1 patch on top of mine, or should I
> include it and credit you?

Feel free to include X12 Gen 1 directly in your patch series and
credit me if you want to, I'm really new to this so I have no idea
what effort gets credit and what doesn't. definitely Cc me when you
send
them and I'll be glad to test on my machine.

Best,
Mat=C4=9Bj
