Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633429;
	b=UBpmxqHMrBR+PP/MhSW4yGH0E8KYwfAhybmOWHyFEoZQAPp5ZbAwv/bzaHDxd8ETWfwA
	 A1btVb062WF7xTXMYvDw/9vuW3B2dSGTvOkt9obLqLOFhyKmrXZ4Td0FS/17B2q12yHz7
	 Y4LxuVT4zYrEzidjr/4zA/eppqOg/mhL1SwBW04lvWEAf4Gtn3/Dmc8pcWjen0DG6BoGW
	 UTqVWcbndXct8bJioUqDEOMLwSWYGbM2RLytg/oCuVXgmzCtPH0zY9VJFGKOdH5q3kxIU
	 fD8lm8hCgHY2jhUsi8QU8wUYqCHrDB579bZXE+m3mw83n7R1MUomtweqZ05gMYeb9zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
	b=PyloZsSIcuquXrNaHfR0sQt6K2khZlwtLJZQKCCsMfH5WmClsl8s7Z1nlsJ4Ojj9F9MI
	 i95DkiseAsdXFZssDiIRM1SHBc8GyW5yQ7T18QwKHvZD9x624z4hsEgEdXJuBDD0DIeWm
	 MeCctce4yHU6iOZKrhGYlGQqVpYTohnaTjAhh9+bNCKPLhNh7sOlSj1Lf2qqV8jfnfOa1
	 aGvoigmK30VSU/c65rCRqTPMiexZzkDK/N9BNlCiFPByYKWlpnsSI0QFwMyjzWB+EN5zJ
	 XlBUp4R2h4erh6QFx504NRtt9HXD3TYxRHDcFzDvliBfMrDpszGnfvwCNqpJWkO3V8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjxCE3qX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB64606A321
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 08:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB64606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjxCE3qX
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c527383d51eso323371166b.0
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 00:50:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796633427; cv=none;
        d=google.com; s=arc-20260327;
        b=pKJdsaXsDsHw4AIDCbMivLWiWOUtvfMYJKz/YLA7GW6wkGOGKNtU3ExNu+V0Nzgv+U
         7bBf/x9KyFiCtf6dResM+wRskCw267G49Yne4Nkf+P+RVXwM/uyrnFdRj+evBgqVuYGU
         HjAPNpo4xBiZ2PLssfbiKfnVHO1cVV9Mc9i6jBplOO0VXr7iQBNvWizDUPBi3TRf/W69
         8W/4dUEM5vIWp0nD4GxBAyiy/eZD3UV+k/383n6q9BngnHe4HuPz8xQ2y6Z0Q6PViB07
         haNIq6Wg7uZK7dXCmFqPfWU8jsyOI5310VMKNJ7KRbSYS2pK8NVxZceoZRPjYkTpt9WR
         BZDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        fh=B4YZ+AUqUumPXs17cVYoVpMsO79FUM9JZS2AmpCyuTA=;
        b=LuJAHFClzTXlYyI0itUwM2ENc+qlpWnAwguhK1EeNt0bTHviiXx+lUtl7IUgXn8XYj
         bGX4SVk3t3E9BiqZOlbRDl9XhqUd/Hnp2hJcyG2Cpn6iW+3AYnM2ZsJBB62pHtGWyshY
         88pwOGikiv0W4su2+nP24zQ/j7KvFPn24VesZyzz8Od2caTV61NPR1XBqksQOiSQwry+
         8K2Uvd7VRCJgrQu3yfDYInPhcG+RBcYgftX9sPKQbLXIeHOEw+sF2qyV6Z5Jh0VTGOjs
         pEU6H+X5q9pnMvFVZYoX1VzDKSJC3afqVXsTqKONE/GHzQIvTFKiCHQd3yHgm0Gtlem5
         Z2bQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633427; x=1797238227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=MjxCE3qXToMJeNG69+xsQgxyTF4VFUlF747rocVHEKVlth2co6hRgnivw/Mc/XOgul
         cQFaOpP1IAhferhhdv8LQ0lgO2TVstELux9FYyNjvnMVfkYsjqiKN8hczRAFCWvVBnNi
         TdMd14dq2FZ+kSfRmVb+VBGHk4vPRNIg1PaooWW/qsKqfJiVJkRBUrqzHMot2JeJb9ge
         3A7C63sBrRwQsXrJS30zcX3xkeV4PbKmHttmLuGrbM/XsRxgWOSuRuJrtfsA9Xl9a2Io
         vSm2XOttXoMz6PEmr+5u2ICvIsDIzHQQqF0MeOSnWSRieMFx0SRHCqkiHf0HIQFQCPWD
         yKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633427; x=1797238227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=FIL6lx+P/f1MYRY9LWVQ71x0yRT1Yhxit1uGy9MSVJ1SOKgxDmqekaxl8OZwNJKxyG
         5G5kTbFVwkXnJnGtDyuSXfgExJ8dyEA+IXXhK6EHdZ7HHNzwUjw/wVrupqrrdqboxDtG
         WlX1jE67UpTrmw5A2Vf0E/RWucijiR25NMpU+JRaIqICvKHCUYJDdbRndixc5zMfdsyd
         FlPz1bv09H44Zuj4uzoPHaFPvoARdOKLTqUEwUHUGRDRi8sIheaAwtnlJ3Q3uTd6+JR9
         4QMFWlKmQB+wcKErt2JMFNSsbydXYKGFR5Yuug8sc0VQF1bi44U/qSsxZLI8p+DuI/8G
         ESOA==
X-Forwarded-Encrypted: i=1; AL+hErGYbSQavT5HQZd+yXxWELM9v1u1c9QwPUozAGNCwLtyIuJqucu/Qm7ZzdZZvOoGDh/ode5reabK0kACYg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8TQMXUBqKHy92rcwGUxYEQY7MdRl7w15YxWaGwskK1VEZ7FFBJ
	tP5vRxCXq7seEWhnKjESYV4u9GCANpnbAsQvipKViZ3zIiCCpc2QtWbtcmic3QPX94wJpoexgp0
	WXypw+9oPFzImpNeFSBPan55NdPVgty0=
X-Gm-Gg: AZFdTZeqVWsmPvacVMm3O3B1HevBkmLwlQex5E9D7GqN4/+SxE5InqQT1uz+oDXQQ5N
	+dwIACpkMop3BNrSa9IK1dY8fmYmq9fAq+ldA7DKsX3gmbhWwdy76Of/k4A4WE0JBKS0+Ela9zv
	oZdTQLJIUlKw0LLj7BOGJQnum/xp9XsxOCHXnvtPR5XocLoqxV/sFzfhZnVZ5w5C3LeC83qasar
	e2ElwnDU3qUe8qzz8P2LsAfzJsyXqmAj0H8K+J6SoMzkYAyoW7zHuUIB8vlkvn8ZCPQd6xk5ukc
	1QoJEtOgB90ZB7BZykO0jcMEXTSrJiKKmJ0kAknW/OHzrlS/fMbDT4FM7IBIkaQ0yunj7ex+uTw
	8c9xqPKKgyu+fpBzaoqNzp5+laDDAd+sVUFUucz9CxQFXB4NCMH9Egy9DUI7+y3AVKlTk3a0QFB
	7mJDcPzJ63M7O1W+kQ3LDOP9Wc7Onsyy+t6qalzjeJJI6H81tyZwDuPFz/1fhAHlLeQmk7VKLZQ
	Ho=
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id
 a640c23a62f3a-c5249062439mr847425966b.10.1796633427086; Mon, 07 Dec 2026
 00:50:27 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com> <20261206-axp192-v7-8-0200fc77da53@gmail.com>
 <axTnsH2GJSzR2I9C@google.com>
In-Reply-To: <axTnsH2GJSzR2I9C@google.com>
From: =?UTF-8?B?TcOhdMOpIE1vbG7DoXI=?= <r4nd3l8888@gmail.com>
Date: Mon, 7 Dec 2026 09:49:50 +0100
X-Gm-Features: Aa3M54oAQ7GdoW-zSTzUx6t9FAqrsZHYJ51udLBtsbG5ph7K33ufQIOfrdXSafE
Message-ID: <CAGj8ho2r_pW2Se-NerE9hAyrZ84NmJ3kMouow2s=bUG0ZBN-6g@mail.gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Lee Jones <lee@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes. The AXP192 cell passes the short-press and long-press interrupts
under the existing PEK_DBR/PEK_DBF names. So the driver still requests
both and with press_events_only each of them reports a full
press/release. If you'd prefer I can give them their own names
(PEK_SHORT/PEK_LONG) in v8 to make that clearer.

(I'm switching to this address for the series from v8 on.)

Thanks,
M=C3=A1t=C3=A9

On Sun, 6 Dec 2026 at 05:44, Dmitry Torokhov <dmitry.torokhov@gmail.com> wr=
ote:
>
> On Sun, Dec 06, 2026 at 04:09:00AM +0100, Moln=C3=A1r M=C3=A1t=C3=A9 via =
B4 Relay wrote:
> > From: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> >
> > The AXP192 has no rising/falling edge interrupts for the power key.
> > It only raises short-press and long-press events, after the key has
> > been released. Add an axp192-pek variant that reports each of those as
> > a complete press, so userspace sees a normal KEY_POWER press/release.
> >
> > Set the variant info before the input device is registered, as the
> > interrupt handler now uses it.
> >
> > Signed-off-by: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> > ---
> >  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
> >  1 file changed, 27 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20=
x-pek.c
> > index a02cdabcf..739da57ca 100644
> > --- a/drivers/input/misc/axp20x-pek.c
> > +++ b/drivers/input/misc/axp20x-pek.c
> > @@ -35,6 +35,11 @@ struct axp20x_info {
> >       unsigned int startup_mask;
> >       const struct axp20x_time *shutdown_time;
> >       unsigned int shutdown_mask;
> > +     /*
> > +      * The PMIC only reports short and long presses after the button =
is
> > +      * released, not the edges, so each event is a complete press.
> > +      */
> > +     bool press_events_only;
>
> Does it still register 2 interrupts?
>
> Thanks.
>
> --
> Dmitry
