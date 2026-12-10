Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905394;
	b=GzmNWCTTpeYS3lYznybGs1HB2KsanLTM7hTKoQ4PfcMtKk98W+jdHmUV9gcmrvjPhm8o
	 HuaxeLGmAi7kBUZDStgBeitbw0hjDVwjIMVhjLtSjcuIXOGr+3lBjepTSyqJiQ1t9M4iT
	 rQpUvwM/TCuD+VARfTXpH5cLHuo76l8rPHeW7RaihhiWNk+evtJZtAFqDLWW0L7tRDzCS
	 CMXV1XtiQULTAXmfF7H9oIN42opA68kIvLIu4r6p8OLmGxp4BC6XYrLkipN5gnW/BJdQP
	 Nxx0+7Dw/HPKQ41W9jIpt91lKoye+zJoP84K6L6E/0HnTt0l0G7o2ymfGWzdFvJLwUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Disposition-Notification-To:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=xjvz59yYpxkqGfrnvFmopC7wjNu5mvKj9k25Q5dv0J8=;
	b=XP5nCNNe8Iz95IwhlbasoeoKrxys7sDDsQ4YzcvMr16GeCnz5QRxB5ksyowiueiB1+6A
	 lnRASuDiBxKmUjk3PfMAPg33K1NVgYlMeMI2xAEmtUrpmzs+/Lx7Sy8sPGyFb7yYd7NnS
	 6NxCQdaqjfeLzK/2YYOac399GkqkFqBjlrLUWa3hAGFN4B34WwXwG/Rh5eEPP7Sz+hDkC
	 PIBDzAZb5vhnrBQ+LBvtnUCZ15SdJ+5GKg2vPyxidyvDCAv5b9J0QfdbUwVAg/lWfzCqU
	 GAV9jLUZgaz5D5eGgO87NuVv7r0FqCV+PyjtRYZG5sbs81NGbY9F1Wy6+esmw7bdbmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPhcfZKn;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6B7606A32E
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 12:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6B7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPhcfZKn
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bae06f2b8aso322251a12.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 04:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905392; x=1797510192; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :disposition-notification-to:references:in-reply-to:date:to:from
         :subject:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjvz59yYpxkqGfrnvFmopC7wjNu5mvKj9k25Q5dv0J8=;
        b=wPhcfZKnHcg3o43zzaUzT/SSt84w1yAFA8V7XncykamMwZ2US0PsO+h7PHdiCRAVOy
         zRhusflxczcKgihtGvGfLo0S0uY86sFxKeDGxInrn3kR5TxCoLsLWOcAsmWEh/sMFlWJ
         LYqdWLZLDCvbqEvR9yaZoxVIuT5uxtmwZsymsVWrqs/bKBv3rXztg2IFImQB5kM6Zrj/
         AvWe54gd6Y/fxE53MqRLRX+2NOf03OIeX+dXnEsKhedOZwzi/8htfsIVux346F16louo
         vfo0YTG4uwUg5AEUnl5EehX/01Aai1902jswhBCmkZfXFVOySyPMtaYgF7AaDkWLgLDm
         Zgsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905392; x=1797510192;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :disposition-notification-to:references:in-reply-to:date:to:from
         :subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xjvz59yYpxkqGfrnvFmopC7wjNu5mvKj9k25Q5dv0J8=;
        b=Xn8YB9fu0GfXHzuHcz8I8wX5OB9brnaxi9um2lkld+EMRJp3/NR6ZemFwPvwejEfr3
         dqApjiehQrno8mxu3G7rFTAyS5GD3+C5Ijel/5MbNslctXp+ExdffZ4AFgKOe36yaiRh
         JcjFCEErPcj6uEl86ldPk9On3HzzrKJ7EZNPkB8PhLorDAijDJ2XqJNwQMnpSuKzsart
         f5OZaLrfcCrD3tvmGCbHNEd6+1K80rW7wlyNGXWFNAFJCLAsvH99LB9ayAagF6YKpVX8
         xR0GCrNeeK6L6snhN2wf/uftc09tWP45OHltn5+e1inoDtvIaOHyr7d++muObbQwbytZ
         q+bw==
X-Forwarded-Encrypted: i=1; AL+hErF9m90Dt7gJhc3sFbwzexEfsIrR42mqoV+UXt1HSGIkbKfLtegLm6pJyyduJcZ2vsywYU1jk54oe5kb8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE02LbekG//oJ3Zuq0VPaxYnox0OnlD4nEa+D8WPMYriwICh3/m
	J00TI1EO3AGmGdah3ujy4WERMcyfswHQQ1fOhWV/ASgHg8jxoei625Iq
X-Gm-Gg: AZFdTZeLzRkhfoHmIb7eZB6eJj9/UuUL3knjlV68lomzQAkS5ssGjM7+b7rJvyFS6a/
	t/wuq6s/5Vr9B/AfzJExSVkyZmtpFg6P6sH7CAnm7AyWP12QdO8axRWccku0/pzNaei2ousEdYI
	7ozwpSiY7fu5kxcD3tuL0KQPSE1OozMiX8oAwwCo4ybkuys4FnHS9KtD57nFGvVAnCogwuTRyD/
	1Zo7wxBnArNj1COuh1ynWiajQkOltuWfn/Sh8l/O4QenyW3FqRVg7Ty9XbinYwarkNeWQ0dWbVK
	uzCUJDMJUJFOl7GtveXrJA8kTCl42OW/8qzv/KEf8aMyygFQikp73pNjBCZ62UJ/CfWbN8o5Fwz
	ytTdyMO5BiHSqwA3i4M2ekfD8tOwgxbuhpp2rVBhPL7cjjvBD60URd2j9EYtsyKNNOZLTb1Q8I2
	o8SF4SPzXekEHJlf9xppsAKdXnYhuh6wPXDTicigdCbh9+qm4byxoVKXfI8f05Cy950AdZqNuJq
	rQhdp+aE9YMQjI48uIl9JpIgVyBLhC1nRA1F6VMG8pMV3i/BG0/bghlMqrLDj12rshweERVleoq
	Pjt+qc7y9A36UO4ocO+mENV3Up6Sp019pwak52/0TJ8A2HOSQKMWPJ+nAs3QByBfs0MMUJy4dfW
	Vc0u9/2u04sjuFg==
X-Received: by 2002:a17:906:15cc:b0:c55:85f4:859c with SMTP id a640c23a62f3a-c559ed39949mr305583666b.2.1796905391669;
        Thu, 10 Dec 2026 04:23:11 -0800 (PST)
Received: from [192.168.1.239] (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c1048dsm186350766b.46.2026.12.10.04.23.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:23:11 -0800 (PST)
Message-ID: <3d185c84ee6901374c15d9f47c5163bc82eb7a7e.camel@gmail.com>
Subject: Re: Fwd: Sidewinder FF2 Force Feedback Negative Saturation issue
From: Tomasz =?UTF-8?Q?Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: James Carthew <jcarthew@gmail.com>, linux-input@vger.kernel.org
Date: Thu, 10 Dec 2026 13:23:08 +0100
In-Reply-To: <CAK1+2arayKFgA0uEZtx=FvRE4otdLqCzETmd6iJNW2ho6sEX1w@mail.gmail.com>
References: 
	<CAK1+2araPO8R43RyiXiM6iPKMyXThzn1HuZOJ4tWgPayiMevWg@mail.gmail.com>
	 <CAK1+2arayKFgA0uEZtx=FvRE4otdLqCzETmd6iJNW2ho6sEX1w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-06 at 13:31 +1100, James Carthew wrote:
> HID: pidff: negative saturation of condition effects is scaled as
> signed, so values above 0x7FFF become near zero
>=20
> Component: drivers/hid/usbhid/hid-pidff.c, pidff_set_condition_report()
>=20
> Description:
> In struct ff_condition_effect, left_saturation and right_saturation
> are both __u16 (0=E2=80=930xFFFF). pidff_set_condition_report() handles t=
hem
> differently:
>=20
> pidff_set(&pidff->set_condition[PID_POS_SATURATION],
>           effect->u.condition[i].right_saturation);          /* u16: corr=
ect */
> ...
> if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_SATURATION))
>         pidff_set_signed(&pidff->set_condition[PID_NEG_SATURATION],
>                          effect->u.condition[i].left_saturation);   /*
> takes s16 */
>=20
> pidff_set_signed() takes an s16, so any left_saturation above 0x7FFF
> wraps to a negative number. For example, 0xFFFF becomes =E2=88=921. The r=
esult
> is then scaled to the HID field:
> - If the field's logical_minimum >=3D 0, =E2=88=921 becomes pidff_rescale=
(1,
> 32768, field), which is about logical_minimum, roughly 0.
> - If the field's logical_minimum < 0, it becomes
> pidff_rescale_signed(-1, field), which is also about 0.
>=20
> Any negative saturation above 50% is wrong, and full saturation is the
> worst case: it is sent to the device as roughly zero. The positive
> side is sent correctly. Every condition effect (spring, damper,
> friction, inertia) loses its force on the negative side.
>=20
> Impact / how it shows up:
> - Spring and damper effects work in one direction of travel only, and
> are weak or absent in the other.
> - Reproduced with a Microsoft SideWinder Force Feedback 2 under Wine
> 11.13 on kernel 7.3.4. A DirectInput GUID_Damper and GUID_Spring with
> dwPositiveSaturation =3D dwNegativeSaturation =3D 10000 and equal
> coefficients produced resistance on only half the axis.
> - Wine reaches the kernel as follows:
>   a. Wine's virtual PID device declares saturation as logical 0=E2=80=930=
xFFFF.
>   b. Wine's evdev backend (dlls/winebus.sys/bus_udev.c) copies the
> values straight into ff_condition_effect, so full saturation arrives
> as 0xFFFF.
>   c. Wine's own fallback for conditions without parameters sets
> left_saturation =3D 65535, which hits the same bug.
> - This is not specific to Wine. Any evdev client that sets
> left_saturation > 0x7FFF is affected, and 0xFFFF is the natural "full"
> value.
>=20
> Also confirmed via a test application which bypasses WINE see attached
> pidff_set_test.c file.
>=20
> Steps to reproduce (plain evdev, no Wine):
> 1. Upload an FF_DAMPER or FF_SPRING effect with left_coeff =3D
> right_coeff =3D 0x7FFF and left_saturation =3D right_saturation =3D 0xFFF=
F.
> 2. Play the effect.
> 3. Move the stick through its full range on that axis. Force is felt
> in one direction or on one side of centre only.
> 4. Repeat with left_saturation =3D 0x7FFF. Both sides now behave the same=
.
>=20
> Expected: negative saturation is scaled the same way as positive
> saturation (unsigned 0=E2=80=930xFFFF across the field's logical range).
>=20
> Suggested fix:
>                 if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_SATURAT=
ION))
> -
> pidff_set_signed(&pidff->set_condition[PID_NEG_SATURATION],
> -                                       effect->u.condition[i].left_satur=
ation);
> +                       pidff_set(&pidff->set_condition[PID_NEG_SATURATIO=
N],
> +                                 effect->u.condition[i].left_saturation)=
;
>=20
> Workaround (userspace): keep left_saturation <=3D 0x7FFF. That value
> goes through the signed path and still maps to about full scale.
>=20
> ---
> Device ID: Bus 001 Device 023: ID 045e:001b Microsoft Corp. SideWinder
> Force Feedback 2 Joystick
>=20
> Test Application attached pidff_set_test.c

This will be resolved in an upcoming patch series
