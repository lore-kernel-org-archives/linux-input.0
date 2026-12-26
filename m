Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798327858;
	b=4k99zxPbGRjAYyOB9uljSDddX5AuG+e/m6fXug8X/PNJ4BPdRNLKT/5f0KyOADqf4Y+m
	 RhcpwUbtNUaloUN07WALEfHVQSjHrFBuXFIfv2DXpBzY2fomQczuxUf5YIr3nnpWSCSzA
	 RN023WlWcevNYJ9KM4hjZg1Gt903xexM657rGdv+24e1yngo47pUi5iHupxf8EErPXIlH
	 odlLOj0786lqBXoA6YClIkrn0XwE6Frn2cUfTaJFHooyvMDi4+0yzTXsPwK+kP63v/MKQ
	 G037Ay2gzyOaN3EJHZINaV5Gq06KtxkcChE0tJDhNaW0K3Xqdnky57FnNub8jybDPqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
	b=bL8oad2FTmhx4ylNb2t7MsDgkWvDdLuLZip5ay97vOKBf03U7k3nMRI0vqn6GfR4pDiH
	 +GdYs/yWBGT2MF7xUoYGlMR/ZOr50bvNZBap+MBRpNpCPpuBwcOTWxM1JWdnobk+QnPHb
	 7HwGQxR0eCeQc0/CM4IYW8WSwZb3m13M9+3Yzq3BaLKFty08t3rTj7PvYZm5Ur+rC2Dmj
	 5kpsSuHuAe+rmzmkh2P9lgia/pqamRvHAXmD5Yiol9SSbNoSJp24pVGNXIldUvrU54Y7g
	 SoJBw3MsdWWHIMxRhrQ4mp2GgboH3oYagb63nNRe/33ijMaEtJxzmAZcymkxj/TfzAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jh3Bo6Bc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7A7606A320
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A7A7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jh3Bo6Bc
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8f0a24ec2so42013737b3.2
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:30:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798327857; cv=none;
        d=google.com; s=arc-20260327;
        b=gqA/LiFbP6QU+Kr0VmdUJblPGTFrevA8AjJxK2pNyqlYdxDz+RsrE0JUjecY+ab3Xs
         o9BRDg4f8/TnmWzLZJgQecIo8bVUDXBZknvXePEdLj5n+MUIvD485KqRhMyXX32y8CxU
         fIvwS0Je6xTk6ew8YyyMTXMafhHPtrHPwPUOwgH46fKa2X6feK3P3BzPJaSkAx7LUTt/
         HF8p/7YdS5Q+lBZk3xNUTpp70btzSeoYMocMozs+CPKjEgCbxJJ2KPeoTyEd1b5Ymyph
         J2VUKosRtJtFq2vRhWiUm8ZawPGAA5Q1uZTrXr3Hon7L5bJOGICVppxbk9kUBqdCthGo
         FllQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
        fh=/9PA+nez0weCpq5mxfGJuhJfnTOwMTGI8bTfO4DU7rI=;
        b=GuWySNclMgNtiO4be98UjCbG8Xl/9QK25gQN4WN2297auJTHUHu2tlgetEnIJdpZwf
         m/HqMEIcd8JzmKCyaTQ0GI5kISi8S8BZk0dkMPWIplXBWad4ZbLTmE6XFnvRz49ujPCD
         dhxLOOWurLJ8gczWql0np0snPW0mLIdY8w0ZejybHCORH7mVm+81d9Rzn6KK8YkD9ImA
         uauuZisNHaeXFewe9r/ckptn5V57pH0xPNZTke2KwU42Nc8t24gX0zXqOWIcclkYbQuJ
         vlQhoYHy5t0CImZSHosZuxvq7GuFAYJhIa+yTkf1cRZzL9ejcB8K6o9ubU/CGMAornTi
         8GTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798327857; x=1798932657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
        b=Jh3Bo6BcBRdBnCGIiEK9VHjYUXbbGLodglgQ3ZzO3/QqvxI6otNXHAg944r1taK+po
         pQ7Ddg+Wvgy2pnR7sRN/CxWYMEcyWYFjwR/fgu4TVkiUbdkl/GvNqY3h4F+YTYHlq1RA
         0qQHa+PHuO1WerjrD2+38xOor5NW2LcI4hUchfZRoAyWSoOB6Zl+Z2yAe+WcHqgJsLeV
         O/JE/fg404wzvCCF91P/f9P3NOJxj+ZdIILZox/g7aeJsyOnbbi1Na8Ppd9Jxhlr6uf8
         KH360jw7jfiiRwTEvn6gO3MU4fUD/ZWNO1c2/+Uga+YjA4yur80oU89pRbDNQN97pIAZ
         N5qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798327857; x=1798932657;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
        b=oEYns1nRvaWDX6HQDZSXLBZZt4DrlgMEFzc0YqM5Y6Ib/Yuo9XvvCMXvy9CPLb/yT/
         NwBmL6yDjEQwTzxTkV0qDFqBJyRPFytoZg3jFd6k5lhk+0QSPh1R6SU9NVSKsSD2rN2X
         np8p+QUoFr2gmUaXpBqfVJ2uarSrphKWLM0pFZAFTVRl6tmj7MkGNTehLE+pg5RTRTW/
         p9rQsoT5ooZx4wpIv+7HXOo8YIt5SLhpxEUint/0vFc0O7/68gzpbCL1rM08VYbG0aUI
         0xqZEAUO/C+vTZfh8LQ6oz1V34gM+I9DZpawnPF3wRHwYnT8NSu650TX9nFFuC6cngE/
         Ed3A==
X-Gm-Message-State: AB4q+uFz8wIW+Qz3N516l1UWrE/e/X1cVD1MpmWfIPeE6LQVOyRuzS+S
	H8qlyN9szy044KmLswiInFBavtLcyxeYLErQvIVVo8OUHe0lnlIjj33v4qRMV3XDABEPSXlXliN
	1PJnO9iA7rnNBfbXGFL3FsTLjM4ajIgI=
X-Gm-Gg: AZFdTZezSs2zQk4tCubsxh5eYZSDm/kDKPgffoMe6S8vUd34PG5xdMO2kXYF/fYf8tm
	y392WUogfwxsVvv2L24NmMhrzRIRl8Hffb90dmmqSVMWRLgiSaIEJpTHDIqR/Lqa/tVvH9To3aa
	fTVEzTCbamue24NtTNLzvjfzIMH3bt1RXkDbeGq5uhXIabTob7SOwBr1Vf6FDjpB/DM8gALMJYB
	129stOKpomP42noPQJlrwWqOA3kiHVGGcaF790tUFWpY4pEItkc5VG16MnEbjSUIbT3akjFs7MI
	ZvcFVpjrFM1BwFLXdMun1zEhvd5gQ8Exgw+HVZwiiBXx9fh1SA6KU5XnKwjBD33N5QGiyBR04y5
	V93820n8evoLVGLs6G6+njgV/yi2EHOTblR8F8DF7WncqQA4YkLI5iDKrMw9GvXsOrGoDG8HJDY
	7DJ/7mIHL8Dm5iNxAAO5z7fElvcwkCcisx6dp4sQA2iP97fnhKYel+yQsLFUIuNLVDa6JFvg==
X-Received: by 2002:a05:690c:3588:b0:8b9:3d8e:18fb with SMTP id
 00721157ae682-8b93d8e1aedmr21072017b3.47.1798327857053; Sat, 26 Dec 2026
 15:30:57 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Sun, 27 Dec 2026 01:30:45 +0200
X-Gm-Features: Aa3M54q3aMypW1C5FZU_5k2PyBZ_ySAHuWvC5b-oODrbQOme82gnxUwFPeTFqHM
Message-ID: <CA+zHp_aX1-z744wLd+6j7Rx2arAAy-SHN-M5KxVUZDf=+MMArg@mail.gmail.com>
Subject: Re: [PATCH 0/4] Input: synaptics-rmi4 - F01 doze and suspend fixes
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, lovekeshsolanki00@gmail.com, 
	=?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	Benjamin Tissoires <bentiss@kernel.org>, Andrew Duggan <aduggan@synaptics.com>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Dmitry Torokhov wrote:
> Naor, if you have time, I would appreciate it if you could give the
> full series a spin on your T490 as well.

The full series works here too.

I applied all four patches to 7.3.9 with nothing else changed, loaded
the driver 8 times and tapped six times on each load. All 8 loads were
good and all 48 taps registered as clicks. The TrackPoint setup was fast
every time (about 0.16 s), and there were no new kernel messages.

3 of the 48 taps were only a single frame long, against none of 48 in
the same test with patch 1 alone. My taps were a bit shorter overall
this time, so I think that's just me. On bad loads, some taps don't
register at all, and that didn't happen here.

What this covers on this laptop:

  patch 1    tested, now 20 of 20 loads good with it, counting the 12
             from my last mail
  patch 2    not tested beyond loading the driver: suspend doesn't work
             reliably on this machine, so I can't test it properly
  patch 3    not used here (no device tree)
  patch 4    tested, in these 8 loads

So for patch 4, please add:

Tested-by: Naor Livne <naorlivne@gmail.com>

As before, an AI assistant (Claude) helped with the test scripts and
analysis. I have manually reviewed all of the AI's work.

Appreciate the quick turnaround,
Naor Livne

=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=90=D7=
=B3, 27 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-1:06 =D7=9E=D7=90=D7=AA =
=E2=80=AADmitry Torokhov=E2=80=AC=E2=80=8F
<=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> This series fixes a missed-tap regression on ThinkPad T490 (LEN205b,
> TM3471-010) over RMI4/SMBus where writing 0 back to the F01 doze
> holdoff register overwrites firmware-internal holdoff state, along with
> related F01 suspend, DT property parsing, and doze configuration issues
> spotted while looking into it.
>
> Patch 1 is the minimal fix intended for stable and for-linus. The
> follow-up patches are intended for next: keeping cached ctrl0 unchanged
> across suspend so SMBus/HID resume does not write sleep mode during
> reset, fixing syna,doze-holdoff-ms scaling and u8 clamping in OF probe,
> and leaving unmodified F01 doze defaults untouched instead of reading
> and rewriting them.
>
> Naor, if you have time, I would appreciate it if you could give the
> full series a spin on your T490 as well.
>
> Thanks.
>
> Dmitry Torokhov (4):
>   Input: synaptics-rmi4 - do not write zero doze_holdoff in F01 config
>   Input: synaptics-rmi4 - keep F01 ctrl0 unchanged across suspend
>   Input: synaptics-rmi4 - fix F01 DT doze_holdoff scaling and clamping
>   Input: synaptics-rmi4 - only write configured F01 doze parameters
>
>  drivers/input/rmi4/rmi_f01.c | 152 ++++++++++++-------------------------=
------
>  1 file changed, 43 insertions(+), 109 deletions(-)
>
> --
> 2.98.0.rc2.307.g244b56dba8-goog
>
