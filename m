Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842431;
	b=EP11kiQCPCsdazz6urvQd331nfWKA8uozBhPLROLBOsuM7GWUXXQi0w+eScO1qY+AZKa
	 TxyhBnWgtl/OV9SjkMYHxCFiqU8Pxm7rw/Y/KfIhJI/mmru7sQjArVVFM7uIOQfnQFpxI
	 vPpufRTuDl7hzJf5WGhwjXQM/SIK8RywdfdXh7QIYDUT06unjtyNEMaXzYfUdyQczuZza
	 +Ms0q55HsA7uELR5qLnMN/M5X8ypLQXjI+RnRaFNI6O2/9iJZYw0tuRMDGWG9qZszLP3/
	 kQS1XQmat0DUfm5Ezl9PuJO3jeItYVAtAGMsFWD4YAiPXPMDcXIWXVY7CRSiHh/YcqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IkXapenle68bPTodfceF/h3JajQKPQZkWcbSbUCH/Fw=;
	b=wGUzFO5DE2cmHPyM18mNR84XWuEzZlEsjpqW/OKPzWDsnKsEqig91VLwsH5HvL67TWHP
	 aYZpi04eDKlZktUInL7xkdTGx5VuvJGTSM7j2XWktPOxHniJ9ZPDgIZ/PgLKytzLHWvvN
	 pzV00xGExup3ZL8bcq3xcRdSVpE4ZSelT5WRbYB9wx0kqzzczsvxc107CTKTvDkhXkZU8
	 MQhed4EApSBGCgD7021t9QOUkN4lAYKZAGYyIWyjp+Z5tUTaB/ljV9mstuo4pRttudYuM
	 v9y4jTiAHrhIFu3iu+RudYJKoGyADN9UYp3jo6N8X6TbiRyODFjU/KbYJAEDPXBoZAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdwQZu4d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4BF606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdwQZu4d
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d30c054dfso13221981cf.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 10:53:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842430; cv=none;
        d=google.com; s=arc-20260327;
        b=rIK25D7QYjwD8CQHK/9aRTphcENgUTKrNSso2CwuxcGVOeVm84E1i859c3lIPemll7
         MIA90Fd2RsJN6qhswWAPSWILOp+KmZz/I1d1LF1bkPnrURZnCiX+W0ASpz8I7ytZmUEH
         uKirqVnlsokla73ebWWz6IrNFuhMd/AyIXKl85v64h7M1h9TXDKvj6vDIXdrBSC/4SGn
         /I1EzUgKNG0Jto4Iza3fg753BlLnWmVJafJzHF9LCKYfdRiZbyNptZ+/p6EgzKRoYQhY
         mBYcyhyAXv6EK0Tp4E9YU/2tgpUKT5V+doVC6axrzRwnudFtpf9ovtN3Pe6hwlakVm8F
         hAAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IkXapenle68bPTodfceF/h3JajQKPQZkWcbSbUCH/Fw=;
        fh=MgHGG1Z3UI75gZH4ptI073KZ9lGJ5za0nifyNd9NYEY=;
        b=SmeaSGQ/stucWf/PQ23xX/fbdHNTkasoQ49lq9jS+q+YwGhvAiCxM/YpvAltS/pDOb
         ssTuPIH0zsWBN/DI+UBu8I0kYAZwao9Jxv5jZVqYI5gCMYJUXzQWH6mt/OYLrEFPG5nY
         J3xKnN8Ouu+pkvTIcPWpxvu1AVgC7BUjB8ddnUtRWOWai1YxiWf0qRkTfMUXipwllilO
         z1RQXKmEL5Zu0TX97L9nkNxhVbWwA1mM4CzPlYxVH0LzrsF6fSODSG5bq3BpXTGDPRi9
         336YhX1ZJkvNyzPDZdMzLk6kds0KQb2PBxskow4EnD2qxOKmYbU1zlgR0w+lMG5LKmDD
         U5XQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842430; x=1797447230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IkXapenle68bPTodfceF/h3JajQKPQZkWcbSbUCH/Fw=;
        b=jdwQZu4djPhZQQN4xElle2bqeuVYdKmcJEjfsDi2cvmSeeK4iKY7nm6DthinFoAq3T
         OHmr3kuWNc82rTRKM89im/SlyBz/gfUbRHHvaje2vo820IBpPn61srEllRekj5Va+b+e
         rrLoiItTW1N0M5JjKv7XB6n5kSDYrlFkEGnQk34IemNXpOzg5X4rk927OOHcKR/MLlby
         rUm3jPEA/U1NHpkl21MjJ/f6HKL3UZXh+mH4og54D0ui6he6jg6KidYXdjGrSlvmJaai
         2f8pSZE3PP0RD5MdbpDvJpXLZF4Z8NYwGmJB2TpZ+ejlKaYgeJrxVD4gBO+S9Jsg1Z85
         FTgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842430; x=1797447230;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IkXapenle68bPTodfceF/h3JajQKPQZkWcbSbUCH/Fw=;
        b=FG+KIlr5L6OLYZV7q8RTKLomKk2GN1jK9PTrBLfshq8LDOUH9BeoYRqbNKDOs98ynC
         5eK6+jV0LA1CFqNKCJv/HvaA+5c4NaEH8vMoCByPP2Bq3Jp/Uy5KF/+/QlEHqo1DvG8H
         /A17rH8VBigJY24bZL/ic8hqCBWOLiGsDSvEeeYwUC/rooidOcdDdH4jqY9jROvbhg5x
         6z8+5fxJQq7Ww0PPxby0CUU2HPKOXEqWLbN5+c2jTv6njhEF89B4QlYu5K/fzBBM5odY
         JjUaF7/OGpwkJMdQki8FNtRiEXuDMkTcEvsNweX2S05ErkKBge8mkF2oSYRMv96chMoc
         SWQQ==
X-Forwarded-Encrypted: i=1; AL+hErGbRfl8bbbkboUl4lkE8J3DPkmnloCo8lJPyszdhhLB7WivmRoeaBBZDOXGrWzpGChw75k6oKNe2OANPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcQZZIpti/1K+F8SCePn/JuTCuL+9hWy+G9/lmkDx9DZnt0Clr
	GVyrbPgy8GwkFv841Jee4440UGEncUCh5PKMrsN0jAvicCQe6Y30wPU97FWjyazkiuGySo42QFs
	DsTE6lzPXEI1kSiSP4T5z7aB/JVpihXw=
X-Gm-Gg: AZFdTZduqrCIzljUWEmzhJ/GSYCxKE+AJ/7KTCtNuTnUvIoBPXTi+pPDEQRsUbNg3Q+
	pDcc1cN3Ft9gU/muUQK7MSzDXUERGZ+B25IJPeA0SDZAsZCINnvRuqGuxS3oai3L9mU4yet/Sd0
	ovujYezpvkOqRTGxLbo/yhNUZaBVqcNdfcgXISmxkIKwSErhVSb3YpkpcZ2nKqUT2BK8C+02fGo
	70G0EPUJg+WdnbU70F+zY+vVSPwGkGN/RfFsrihYrldgK8J3noWhHUQDvQnA72S+2VERrTWfC3B
	RxAAjjmVQXh53YPY3NKjxFWU3DXQ/tEVB0IS+0Z1sS67OowPRNbd5hg4GSoJxDyzBECDw9JWhst
	U2ktiaj26yDZncKA/469UHo3vqSYPVlfKkBl0
X-Received: by 2002:a05:6214:5090:b0:91e:f65f:e980 with SMTP id
 6a1803df08f44-923c36e7707mr58164496d6.55.1796842429492; Wed, 09 Dec 2026
 10:53:49 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795405057.git.jinmo44.yang@gmail.com> <27712cb2096f247d723284ab0c59da2ecf4f0146.1795405057.git.jinmo44.yang@gmail.com>
In-Reply-To: <27712cb2096f247d723284ab0c59da2ecf4f0146.1795405057.git.jinmo44.yang@gmail.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Wed, 9 Dec 2026 10:53:37 -0800
X-Gm-Features: Aa3M54pFCtrM1JeaiwIU2RlW8ZEPmTQkdHISGLcaRB6ZRKjOB3EEQHpxTrN6N6I
Message-ID: <CANRwn3TWDTATy=bEpWz3ODYUN7dPLrWHF4j+NNk7zqF4EQxDQw@mail.gmail.com>
Subject: Re: [PATCH v5 3/6] HID: wacom: add NULL input guards to
 wacom_intuos_irq() and its helpers
To: Jinmo Yang <jinmo44.yang@gmail.com>, bentiss@kernel.org, jikos@kernel.org
Cc: ping.cheng@wacom.com, jason.gerecke@wacom.com, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Claude Opus 5 <noreply@anthropic.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 22, 2026 at 8:21=E2=80=AFPM Jinmo Yang <jinmo44.yang@gmail.com>=
 wrote:
>
> Since commit 2f985de0afbe ("HID: wacom: fix wacom_intuos_irq NULL
> pen_input deref"), wacom_intuos_irq() no longer dereferences pen_input
> itself.  Its helpers wacom_intuos_inout() and wacom_intuos_general()
> still do, unconditionally: each takes wacom->pen_input into a local and
> calls input_report_*() on it.  pen_input can be NULL when
> wacom_setup_pen_input_capabilities() returns -ENODEV during a successful
> probe.  Both helpers are called only from wacom_intuos_irq(), so guard
> them there, after the pad block so that a device with a valid pad but no
> pen keeps reporting pad events.
>
> wacom_intuos_pad() uses pad_input throughout, but pad_input can be NULL
> when wacom_setup_pad_input_capabilities() returns -ENODEV during a
> successful probe.  Add a NULL guard after the report-ID check.
>
> Adopt the same return convention as wacom_intuos_inout() and
> wacom_intuos_general(): return 1 for "handled, don't sync" and 2 for
> "handled, sync".  Update wacom_intuos_irq() to apply the matching
> "result - 1" transform so that the NULL-guard path (return 1) suppresses
> the spurious input_sync() that the old "return 1" would have triggered
> via wacom_wac_irq().
>
> Fixes: 10059cdc0ad0 ("Input: wacom - split out the pad device for Intuos/=
Cintiq")
> Signed-off-by: Jinmo Yang <jinmo44.yang@gmail.com>
> Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
> ---

Looks good!
Signed-off-by: Jason Gerecke <jason.gerecke@wacom.com>

@Benjamin and @Jiri: this should be the last patch in this version of
the set that was missing my review. It should be in good shape to
merge.

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

>  drivers/hid/wacom_wac.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/hid/wacom_wac.c b/drivers/hid/wacom_wac.c
> index d5c2efcc09b8..b162f40397be 100644
> --- a/drivers/hid/wacom_wac.c
> +++ b/drivers/hid/wacom_wac.c
> @@ -581,6 +581,12 @@ static int wacom_intuos_pad(struct wacom_wac *wacom)
>               data[0] =3D=3D WACOM_REPORT_CINTIQPAD))
>                 return 0;
>
> +       if (!input) {
> +               dev_warn_once(&container_of(wacom, struct wacom, wacom_wa=
c)->hdev->dev,
> +                             "%s: pad_input is NULL\n", __func__);
> +               return 1; /* handled; the -1 in wacom_intuos_irq() suppre=
sses sync */
> +       }
> +
>         if (features->type >=3D INTUOS4S && features->type <=3D INTUOS4L)=
 {
>                 buttons =3D (data[3] << 1) | (data[2] & 0x01);
>                 ring1 =3D data[1];
> @@ -716,7 +722,7 @@ static int wacom_intuos_pad(struct wacom_wac *wacom)
>
>         input_event(input, EV_MSC, MSC_SERIAL, 0xffffffff);
>
> -       return 1;
> +       return 2;
>  }
>
>  static int wacom_intuos_id_mangle(int tool_id)
> @@ -1089,7 +1095,13 @@ static int wacom_intuos_irq(struct wacom_wac *waco=
m_wac)
>         /* process pad events */
>         result =3D wacom_intuos_pad(wacom_wac);
>         if (result)
> -               return result;
> +               return result - 1;
> +
> +       if (!wacom_wac->pen_input) {
> +               dev_warn_once(&wacom->hdev->dev,
> +                             "%s: pen_input is NULL\n", __func__);
> +               return 0;
> +       }
>
>         /* process in/out prox events */
>         result =3D wacom_intuos_inout(wacom_wac);
> --
> 2.43.0
>
>
