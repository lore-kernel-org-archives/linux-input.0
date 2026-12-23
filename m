Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798032315;
	b=pzR6kuW3aWnyNVshw96h/RCb5e8FLDepxoHBUTxxTBvINNjL/htACJjSrwyF/VUh6Qb4
	 kOpBo70BYTX3374weciOjMpqvUvZR1sjQFy7S3t/epxLlRbvT6JmLqmt75pDLxHJkTBZX
	 rbRykAFOhZMaO8Y4dF9zaeZQamFRdqLgqggS9CzQA092B3BWwPL/A/Dm5QIetI9iK7629
	 +RxTdSgkTR/+Ej8fKpPaXqIeYkBEDkrfS9FwV2gGyFXgYpzPWiK78qjHi5FXLoan3OGoW
	 QeZSLIf6U/IPa1TYPqVXocbf6K/SmlA1aF6//mGncLWsgrBM6vm/7HefAKs00QZoKaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nZRvHQWb22NbyyiHebDG7y+hJVgXOIIxkYk1FFoGAWY=;
	b=gS1yACmV4mbrtqw4uMMxMIKMy9uu939yVzNn7d/ZjTflX4TCwPSqt32NcmB3bre8wIHx
	 B2UUUAAHW01VI3/24j8wvILGzQfCVrGNloan3sal19qamnqGB7XvG6oJ6RN1smFnI6Wii
	 QsHcEJ964Icj5U+BMNjXVPl5C5IDEBXCwEk0S066UnP5VHKM/qXxsN81BJDzJ6swdKaBy
	 v+3NoIGvImT0BRmvtW4jW3DsOW4ACPZqGOFx2nYWbiAUVeb+iogA/u18u7cJnf2tV2lTc
	 3p3m5/qEWiHy8ebqD/lx79+sU0DRkW16Yusm2l4debklmNKqfvsOAC9l91ML9PnQZlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzpayuJM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25580606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 13:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25580606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzpayuJM
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5c2755cafso698599e87.1
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 05:25:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032313; cv=none;
        d=google.com; s=arc-20260327;
        b=ny5RJUDt2ZpE5aQhmMlhJ58CwzcreUda0QeqsMwoVGisUBqX1fgSNy9hGUs7Xs1lks
         qm6EPwDrKp6m1jwDcUHOwut8IvX++Z6Tz9DyBFaxfkpnIvmCR6G6xavGKwRSHtErZXik
         LJYY38ETT//I+Bj29WiSKfMu4U+2GjRPi5g30Hbg7cvP+p1p2SCBAfuzGSGRgX/XflU3
         PMvBRHMBb3vSa+eLqurk35ssP3LLuMx7b7nsFVFhO1ILJ8/GkFsyQDgUdQZopGuXCAcy
         gEF4/a13Z55Tb9hoEh7TZ6rZ/i9lzzBYF95xVO5+Tzg1rOqZYw/qJl5pgSOX7CuMjbR6
         5BNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nZRvHQWb22NbyyiHebDG7y+hJVgXOIIxkYk1FFoGAWY=;
        fh=jUyx9yhl+fu3brkWairouIgq49aTaJ5zcGSZ/5Ntcd4=;
        b=JofgFGgdw3eYZmrdvJt7ZdPCBz9qvp/JQzxu/Iiv4CKpIhrUqdZeHJS6FuyAH8QEVc
         IiwgcxUmj2HWMNcsSyhVers6aoMmR6r1pYYF+N8EyoysLzfdPZ7yHEs/GTJDUuthOB0Q
         8SkazIXgb1EXkEBYOxtpKDCBHChxuo5apaA5FIBOWVUCMj09ILhIHYtpWVLZMmPVeSa8
         1EOQd2Wni8z6qZVKFFRU9Tl5lhCPas0jpioNHcBXBNoFynJEEf4NcREOf+uUn8YrxFYN
         yrinnvLWymjlOMsLQNnclBKdL/B2y2sHlXiPkBdcBjBcgoP+L0ko32/C/DQ43UVjAItP
         xI2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032313; x=1798637113; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZRvHQWb22NbyyiHebDG7y+hJVgXOIIxkYk1FFoGAWY=;
        b=rzpayuJMtlplg/NRwWuygLRstFoQozEzS8G4yqeM15AWm/YPLjna8NfuwsZxqNT8C1
         sNFQ4+RsgYwMdCaqnNr7Z+iTBOYnHjUBah+Ck8Zww3wAUlGJJetDHgIJB/tgDw9lHTpd
         ipi39r4HWNtqDPG2sqX1eYeW70vbYslMPdwkQgfNsX2iT+T08hfw0JWYfpClv6UO9vW0
         4PIAdfAHvmfpwK1/aczaOutvCSu1m3Lo8HLyRW0H1MLFQAO9R1cBm07DvoTpIudCiV//
         47Su6lW1xedUVtptqB9FKTWjYq+v+PrvmsNNKrvbHLZero3oH7QM55Iuq2OtmNPG2vkN
         9ANA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032313; x=1798637113;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZRvHQWb22NbyyiHebDG7y+hJVgXOIIxkYk1FFoGAWY=;
        b=jPnZb+FaEW/g0Jp5dmS9EK1fBj65caM1AWTH3rSCewnPbHlsUMee7zlLre3bdpKwWX
         l9ia0JZE5ZuCzOGIEK1wZRGJRptVaLBaxbflMUqGZe6uocXLUDmyX1ROJgnRo7ks9py8
         w82BYCViKCus/0nyykbVg8n0vyL+C8dy1GArTfBDHsPGHY/v1cTMccNeGWkAbfZd/B/k
         vfzEpN3LwZJI3TQAeb04oj9LBW6wXRU46nz3nYumSBq2h/fhaNsg4hFla88IsciNCkyD
         3X57tyT5GT6I7MWhVRtRZIjlc+x1v7GTMcKjj5IV2y1aux6+GQBqw9dEvXUwtu/DFIAD
         sCxw==
X-Gm-Message-State: AB4q+uE+rJlnByPALOr7OdhPvCHKFv0nwLQNbm9S1N2nu80mNzhXWgYc
	W21OOYDuBLtEI5EHUi/k91w3qt2ESC7YGG24JGkBUK8pbDIPi7NxO6H6N3X89GC2wEUJlxOJvPK
	4lUuh+Jg0mnxdmuhFX97FMJGqUqJLSTI=
X-Gm-Gg: AZFdTZfPGv6PsgsezWNMgWQ1dRx4+EnLqICNmfNUAR9LakQgekCsbyA5lccH2K2WqNC
	8yZmLU3d58P4zuquMyroNa6Xqgl5QHh+EWSNqHNqpTRQfzeJNOqamVaNHtYnKiZlA10+/MJIheN
	asgGwOuSedoMl2NQQpmu7NE/2YB9sUcu9g9NNtkBd8ykYkXEJoHFjIrgbL9ePDuY6icpwQtlWJK
	pHvKZ4S9lA2VjcS3mPVFp5RDgz4WhuM5Z8K3ctJhdd8+q8qnvmLFCd+1FpRmgnnIIuOmk00juKm
	Y1gPOMJiTArYhHl46jlfdkW92XLkBmylmzTan4wYXAX3Y7kJ/eHf08fKKUDBQILvro5wfLm6h3f
	K8KJhKYXHKV7D7sSJ8QRGJFVS7QX0FnQB8QwapgHF/kNAYXGtatQfvYBrtqQv0o3dRnnDxl/941
	fAANYhercE9wV9ejmbdsWCM9+R35cpw3+6mpkp7JZVVZe/2VBbAkb5tWWCkwhrcKtFzBGV+oPra
	SLfMQmLmZW1lXw6BvGbT48PQ7ptA44=
X-Received: by 2002:a05:6512:33cd:b0:5c5:9fcc:ac65 with SMTP id
 2adb3069b0e04-5c59fccaddamr1247923e87.43.1798032313111; Wed, 23 Dec 2026
 05:25:13 -0800 (PST)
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
In-Reply-To: <CA+yWORssgh4=FtPU1jVyEG8C1_-ZBxP3JXOv__=be+BzSXpzUw@mail.gmail.com>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Thu, 24 Dec 2026 07:18:12 +0900
X-Gm-Features: Aa3M54reHaabX2w9smAJckSrwFrgLBNVAv3UbayrJ8blbe_0v9PMvngZ9URk48g
Message-ID: <CABxCQKsC7QXTdAFBwkzOOEnYzRsULYQUmeuUGTRV-P9DyAJ5mA@mail.gmail.com>
Subject: Re: ThinkPad X12 Detachable Gen 1 (17ef:60fe) folio keyboard
 backlight via HID 0xC4 & non-functional tpacpi::kbd_backlight
To: =?UTF-8?Q?Mat=C4=9Bj_Duchaj?= <matyduchaj@gmail.com>
Cc: linux-input@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
	jikos@kernel.org, bentiss@kernel.org, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com, mpearson-lenovo@squebb.ca, cchen50@lenovo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mat=C4=9Bj,

Thanks for the report and the detailed logs, they helped a lot.

> Every host Output Report 0x09 write also triggers an immediate
> 03 10 00 18 echo from the firmware.

I checked this on my X13 and X12 Gen 2 folios and see the same thing
on both, so it's not only the X12 Gen 1. The X13 patch is already in
mainline, doesn't handle this.
I'll send a fix later, plus small patches to enable the X12 Gen 1 and
Gen 2, and Cc you on them.

I don't have an X12 Gen 1 here, so it would be great if you could test
them on yours.

> thinkpad_acpi also needs a DMI quirk for "ThinkPad X12 Detachable Gen 1"

Agreed. The X12 Gen 2 has the same problem, so I'm preparing a patch
with a small tpacpi_quirk table for it.
Would you like to send the x12 gen 1 patch on top of mine, or should I
include it and credit you?

One question: your script waits 80 ms before reading 0xC4 after
Fn+Space. Did you see the old value without it?

Regards,

Vishnu

On Tue, Dec 22, 2026 at 11:56=E2=80=AFPM Mat=C4=9Bj Duchaj <matyduchaj@gmai=
l.com> wrote:
>
> Hi all,
>
> I recently filed Kernel Bugzilla #222426 [1] regarding keyboard backlight
> control on the Lenovo ThinkPad X12 Detachable Gen 1 (20UWS07K00, BIOS
> R1GET65W 1.40, EC R1GHT40W) with its detachable USB HID folio keyboard
> (17ef:60fe, Darfon Thinkpad X12 Detachable Gen 1 Folio case -1).
>
> While checking the archives, I noticed Vishnu Sankar's patch
> "[PATCH] HID: lenovo: Add keyboard backlight support for the X13
> detachable folio" (Oct 2026), which uses vendor report 0xC4 with max
> level 2 and suppresses duplicate KEY_KBDILLUMTOGGLE on Fn+Space.
>
> I verified on real X12 Detachable Gen 1 hardware (kernel 7.0.0-44-generic=
)
> that the exact same HID protocol works on 0003:17EF:60FE.0003 (input1):
>   - Feature Report 0xC4 (2 bytes via HIDIOCGFEATURE) reads [0xC4, level]
>     where level is 0=3Doff, 1=3Dlow, 2=3Dhigh (HIDIOCSFEATURE times out).
>   - Output Report 0x09 [0x09, 0xC4, level] sets the physical backlight.
>   - Fn+Space toggles the backlight directly in firmware and emits
>     03 10 00 18 (TP_X12_RAW_HOTKEY_FN_SPACE). Every host Output Report
>     0x09 write also triggers an immediate 03 10 00 18 echo from the
>     firmware.
>
> One important difference compared to the X13 Detachable: on the ThinkPad
> X12 Detachable Gen 1, ACPI MLCG still reports keyboard backlight support,
> so thinkpad_acpi registers a non-functional
> /sys/class/leds/tpacpi::kbd_backlight.
> Because upowerd picks the first kbd_backlight LED, thinkpad_acpi also
> needs a DMI quirk for "ThinkPad X12 Detachable Gen 1" to skip kbdlight
> so userspace binds to the hid-lenovo LED instead.
>
> For reference, I put together a working userspace hidraw bridge and an
> RFC 2-patch draft against torvalds/linux (0c2bc7e77f8a) here [2].
> I'm happy to test any updated hid-lenovo / thinkpad_acpi patches on this
> X12 Detachable Gen 1 hardware.
>
> [1] https://bugzilla.kernel.org/show_bug.cgi?id=3D222426
> [2] https://github.com/MatyEjsr/thinkpad-x12-kbd-backlight
>
> Best regards,
> Mat=C4=9Bj Duchaj



--=20

Regards,

      Vishnu Sankar
